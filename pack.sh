#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -e

# P A R A M S

dbtag=$1
[ "$#" -eq 0 ] || shift
if [ -z "${dbname}" ]; then
  dbname=wn
fi
dbtag=$1
[ "$#" -eq 0 ] || shift
if [ -z "${dbtag}" ]; then
  dbtag=31
fi
dbversion=$1
[ "$#" -eq 0 ] || shift
if [ -z "${dbversion}" ]; then
  dbversion=1
fi
dbdir=$1
[ "$#" -eq 0 ] || shift
if [ -z "${dbdir}" ]; then
  dbdir=sql31
fi

# C O L O R S

source define_colors.sh

# M A I N

echo -e "${C}packing ${Y}${dbtag}${Z}"
echo "ant pack with dbtag=${dbtag}"
# shellcheck disable=SC2086
ant -f make-dist-sql.xml -Ddbdir="${dbdir}" -Ddbname="${dbname}" -Ddbtag=${dbtag} -Dversion="${dbversion}"
