#!/usr/bin/env bash

################################################
# le magike! cada 21 semanas
################################################
magia=(0 2 3 4 5 6 14 15 16 17 18 19 23 26 27 30 33 34 35 36 37 38 39 40 49 56 63 64 65 66 67 68 69 78 79 80 81 82 84 90 91 97 99 100 101 102 103 112 113 114 115 116 117 118 122 129 133 134 135 136 137 138 139)

INTENSIDAD=15
dia_semana=$(date +%w) # domingo 0
offset=$((6-$dia_semana))

echo "Creando commits..."
for i in {364..0}
do

	if [[ ! " ${magia[*]} " =~ " $i " ]]
	then
	  continue
  fi

	# Una semana, para el margen de la derecha
	d=$((i-offset+7))

  fecha=$(date -d "$d days ago" --iso-8601=seconds)

	export GIT_COMMITTER_DATE="$fecha"

	for j in $(seq 1 $INTENSIDAD)
	do
	  git commit \
	    --quiet \
      --allow-empty \
	    --message="$i => $d => $j" \
      --date="$fecha"
  done	

done
echo "Commits creados!"

################################################
# Sin miedo al exito!
################################################
git push --set-upstream origin main --force

