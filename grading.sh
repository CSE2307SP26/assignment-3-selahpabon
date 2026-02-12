#!/bin/bash

EXP=$1
STU=$2

while read LINE
do
	((SCORE=0))
	git clone --quiet https://github.com/CSE2307SP26/$LINE
	cd $LINE
	git checkout --quiet cipher
	HASH=$(git rev-list -n 1 --"cipher@{2026-2-12 10:00:00" cipher)
	javac Cipher.java
	java Cipher
	if [[ -f $STU ]]
	then 
		if  [[ $(cat $STU) == $(cat ../$EXP) ]]
		then
			((SCORE=1))
		fi
	fi
	echo "$LINE:$SCORE"

	cd ..
	rm -rf "$LINE"
done


