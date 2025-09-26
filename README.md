# VASP Rerun Script

A bash script for automatically rerunning incomplete VASP calculations with backup management and parameter adjustment in Linux environments.

## Overview

This script helps manage VASP (Vienna Ab initio Simulation Package) calculations by:
- Creating automatic backups of previous runs
- Copying optimized geometry from CONTCAR to POSCAR
- Displaying unit cell parameters
- Allowing interactive KPOINTS adjustment
- Managing run numbers automatically

## Files

- `rerun.sh` - Main rerun script
- `unitcell.py` - Python utility for calculating unit cell parameters and angles
- `runno` - Text file storing the current run number

## Prerequisites

- VASP installation
- Python 3.x
- Bash shell
- Required VASP files in current directory:
  - `POSCAR` or `CONTCAR`
  - `INCAR`
  - `KPOINTS`
  - `POTCAR`
  - `run-vasp5.4.4` (VASP execution script)

## Installation

1. Place `rerun.sh` and `unitcell.py` in your desired location
2. Make the script executable:
   ```bash
   chmod +x rerun.sh
   ```
3. Ensure `unitcell.py` is accessible (update path in script if needed)
4. Ensure your VASP execution script `runvasp.sh` is in the correct path

## Usage

Run the script from your VASP calculation directory:

```bash
./rerun.sh
```

### Interactive Process

1. **Backup Check**: The script asks if a backup directory already exists
   - Select "No" to create a new backup and continue
   - Select "Yes" to exit without making changes

2. **Automatic Backup**: Creates backup directory `../{current-dir}-backup-{run-number}`
   - Copies: `CONTCAR`, `EIGENVAL`, `IBZKPT`, `INCAR`, `KPOINTS`, `POSCAR`, `run-vasp5.4.4`
   - Moves: `XDATCAR`, `OSZICAR`, `OUTCAR`, `slurm*.out`

3. **Geometry Update**: Automatically copies `CONTCAR` to `POSCAR` for geometry continuation

4. **Unit Cell Display**: Shows current lattice parameters (a, b, c) and angles (α, β, γ)

5. **KPOINTS Adjustment**: Prompts for new k-point mesh values
   ```
   Provide KPOINTS:
   8 8 8
   ```

6. **Job Submission**: Automatically submits the new VASP job

## File Management

### Backed Up Files
- `CONTCAR` - Optimized geometry
- `EIGENVAL` - Eigenvalues
- `IBZKPT` - Irreducible k-points
- `INCAR` - Input parameters
- `KPOINTS` - k-point mesh
- `POSCAR` - Initial geometry
- `run-vasp5.4.4` - VASP execution script

### Moved Files (Archived)
- `XDATCAR` - Trajectory data
- `OSZICAR` - Energy convergence
- `OUTCAR` - Main output file
- `slurm*.out` - SLURM job output files

### Run Number Management

The script maintains a `runno` file that tracks the current run number:
- First run: Creates `runno` with value 1
- Subsequent runs: Increments the number automatically
- Backup directories are named with corresponding run numbers

## Unit Cell Analysis

The `unitcell.py` script calculates:
- Lattice constants (a, b, c) in Ångströms
- Unit cell angles (α, β, γ) in degrees

This information helps monitor structural changes during optimization.

## Example Workflow

```bash
# Initial calculation setup
cd my-vasp-calculation/

# Run initial calculation
sbatch run-vasp5.4.4

# After completion or interruption, rerun:
./rerun.sh

# Select "No" when asked about backup directory
# Review displayed unit cell parameters
# Enter new k-points if needed: 12 12 12
# Script automatically submits new job
```

## Directory Structure After Use

```
parent-directory/
├── my-calculation/              # Current working directory
│   ├── POSCAR                  # Updated from previous CONTCAR
│   ├── INCAR
│   ├── KPOINTS                 # Updated k-points
│   ├── POTCAR
│   ├── runno                   # Current run number
│   └── run-vasp5.4.4
├── my-calculation-backup-1/     # First backup
│   ├── CONTCAR
│   ├── OUTCAR
│   ├── OSZICAR
│   └── ...
└── my-calculation-backup-2/     # Second backup
    └── ...
```

## Troubleshooting

### Common Issues

1. **Permission denied**: Ensure script is executable (`chmod +x rerun.sh`)
2. **Python script not found**: Update path to `unitcell.py` in the script
3. **VASP files missing**: Ensure all required VASP input files are present
4. **runvasp.sh not found**: Update path to your VASP submission script

### Script Customization

- Modify file paths in the script to match your system
- Adjust backed up file list based on your needs
- Change backup directory naming convention if desired

## Notes

- The script is designed for SLURM job management systems
- KPOINTS modification assumes standard VASP format
- Always verify backup contents before deleting original files
- Monitor disk space when creating multiple backups

## Author

Script includes Polish comments indicating development for VASP calculation management in academic/research environments.
