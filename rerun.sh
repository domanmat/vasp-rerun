#!/bin/bash
runno="$(cat runno)"
#jeśli backup nieistnieje to daje mu nr 1 a jeśli istnieje to daje wyższe numery
if [[ $runno -eq "" ]]
then
runno=1
fi
dir=$(basename `pwd` )
echo "Does direcory ../$dir-backup-$runno exist? (1/2)?"
select yn in "Yes" "No"; do
    case $yn in
        No ) echo 'making...';

mkdir -p ../$dir-backup-$runno 
#kopiuje te pliki to backupu z poprzedniego folderu

cp CONTCAR EIGENVAL IBZKPT INCAR KPOINTS POSCAR run-vasp5.4.4 ../$dir-backup-$runno 
mv  XDATCAR OSZICAR OUTCAR slurm*.out ../$dir-backup-$runno 
#usunąłem z cp: CHG CHGCAR PROCAR DOSCAR POTCAR XDATCAR(nie - trajektoria opt) vasprun.xml 
#echo $(($runno+1)) > runno #stara wersja

echo 'Parameters of the cell:'
cp CONTCAR POSCAR

head POSCAR | head -n 5 | tail -n 3 > TEMP
python ~/Skrypty/unitcell.py TEMP 

rm TEMP

echo 'Provide KPOINTS:'

read a b c
#zastępuje czwartą linijkę z pliku KPOINTS zmiennymi abc
sed -i "4s/.*/  $a   $b   $c/" KPOINTS
~/Skrypty/runvasp.sh 
echo $(($runno+1)) > runno #dopiero po wysłaniu zmienia numer runno
exit;;

        Yes ) exit;
    esac
done


