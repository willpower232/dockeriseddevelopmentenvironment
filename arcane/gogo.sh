#!/bin/bash

CONTAINERNAME="arcane"

# encryption key and secret are available from https://getarcane.app/generator but these aren't public for me so not bothered

if [ ! "$(docker ps | grep $CONTAINERNAME)" ]; then
	# https://stackoverflow.com/a/4774063
	SCRIPT_DIR="$(cd "$(dirname "$0")"; pwd -P)"

	source $SCRIPT_DIR/../networks/php.sh

	docker run -dit --restart always \
		--name $CONTAINERNAME \
		--network-alias $CONTAINERNAME-docker \
		--network $NETWORKNAME \
		-v $SCRIPT_DIR/data:/app/data \
		-v /var/run/docker.sock:/var/run/docker.sock \
		-e APP_URL=http://arcane.zz \
		-e PUID=1000 \
		-e PGID=1000 \
		-e ENCRYPTION_KEY=a6824838017c993f79751b614aa59319d6ce22439c90b563c9ee484aa83b439a \
		-e JWT_SECRET=53322dfae0bba6a702494ceef5cbe032b3fd260053d7f493b3597529aea7bd53 \
		ghcr.io/getarcaneapp/arcane
fi
