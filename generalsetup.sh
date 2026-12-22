#!/bin/bash

cp ./ssh-config ~/.ssh/config

if command -v dnf >/dev/null; then 
	./yum-conf.sh
	./dnf-apps.sh
	echo "yum configured"
fi

if command -v git >/dev/null; then
	./git-config.sh
	echo "git configured"
fi
