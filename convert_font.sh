#!/bin/sh

# Copyright 1999 by Jeremy Boulton.
#
# This script compiles the font conversion program, grabs a font from
# the font directory (/usr/lib/kbd/consolefonts) and uses the conversion
# program to generate font_table.h and snipes.psf

rm -f font_table.h snipes.psf
make font_conv
cp /usr/lib/kbd/consolefonts/default8x16.gz origfont.gz
gunzip origfont.gz
./font_conv origfont
rm origfont
mv newfont.h font_table.h
mv newfont snipes.psf
install -m 644 snipes.psf /usr/lib/kbd/consolefonts ||
      echo Please run this script as root so the font can be installed.
