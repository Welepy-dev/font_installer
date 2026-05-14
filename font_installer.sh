#!/bin/bash

FONTFILENAME=$1

moveandcache() {
	sudo mkdir -p /usr/share/fonts/${1//$2}/
	sudo mv "$1" /usr/share/fonts/${1//$2}/
	fc-cache -fv
}

if [[ $FONTFILENAME =~ ([a-zA-Z0-9_]+\.ttf)$ ]]; then
	moveandcache $FONTFILENAME ".ttf"
elif [[ $FONTFILENAME =~ ([a-zA-Z0-9_]+\.zip)$ ]]; then
	unzip $FONTFILENAME -f "{$FONTFILENAME%.zip}"
	cd "{$FONTFILENAME%.zip}"
else
	echo file not fount "$FONTFILENAME"
fi

#if is a .ttf just move it to the 
#if is a .zip file, first unzip it, then move to the /usr/share/fonts/$NAMEOFTHEFONT
