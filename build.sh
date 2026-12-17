#!/bin/bash
mkdir andymissed-purr-tweaks
nmlc andymissed-purr-tweaks.pnml
if [ $? -eq 0 ]
then
    cp andymissed-purr-tweaks.grf andymissed-purr-tweaks
    cp README.md andymissed-purr-tweaks/readme.txt
    cp LICENSE andymissed-purr-tweaks/license.txt
    cp changelog.txt andymissed-purr-tweaks
    tar cvf andymissed-purr-tweaks.tar andymissed-purr-tweaks
    cp -i andymissed-purr-tweaks.tar $HOME/.local/share/openttd/newgrf
    echo -e "\e[92m*** build successful ***"
else
    echo -e "\e[91m*** nmlc could not build newgrf ***"
fi
echo "NML:"
echo "---------------"
nmlc --version

