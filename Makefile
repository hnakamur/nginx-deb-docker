PKG_VERSION=1.31.11+openssl.3.5.10+mod.1
PKG_REL_PREFIX=1hn1
ifdef NO_CACHE
DOCKER_NO_CACHE=--no-cache
endif
LUAJIT_DEB_VERSION=2.1.20261021-1hn1
MODSECURITY_DEB_VERSION=3.0.17-1hn1

LOGUNLIMITED_BUILDER=logunlimited

# Debian 13
deb-debian13: build-debian13
	docker run --rm -v ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian13:/dist nginx-debian13 bash -c \
	"cp /src/*${PKG_VERSION}* /dist/"
	docker run --rm -it nginx-debian13 /src/run-nginx-tests.sh 2>&1 | tee ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian13/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}debian13.log
	xz --force ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian13/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}debian13.log
	tar zcf nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian13.tar.gz ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian13/

build-debian13: buildkit-logunlimited
	mkdir -p nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian13
	PKG_REL_DISTRIB=debian13; \
	(set -x; \
	git config -l | sed -n '/^submodule\.[^.]*\.url/{s|^submodule\.||;s|\.url=|=|;p}' | sort; \
	git submodule status; \
	docker buildx build --progress plain --builder ${LOGUNLIMITED_BUILDER} --load \
		${DOCKER_NO_CACHE} \
		--build-arg OS_TYPE=debian --build-arg OS_VERSION=13 \
		--build-arg PKG_REL_DISTRIB=$${PKG_REL_DISTRIB} \
		--build-arg PKG_VERSION=${PKG_VERSION} \
		--build-arg LUAJIT_DEB_VERSION=${LUAJIT_DEB_VERSION} \
		--build-arg LUAJIT_DEB_OS_ID=debian13 \
		--build-arg MODSECURITY_DEB_VERSION=${MODSECURITY_DEB_VERSION} \
		--build-arg MODSECURITY_DEB_OS_ID=debian13 \
		-t nginx-debian13 . \
	) 2>&1 | tee nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian13/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log && \
	xz --force nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian13/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log

run-debian13:
	docker run --rm -it nginx-debian13 bash

.PHONY: deb-debian13 build-debian13 run-debian13

# Ubuntu 26.04
deb-ubuntu2604: build-ubuntu2604
	docker run --rm -v ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04:/dist nginx-ubuntu2604 bash -c \
	"cp /src/*${PKG_VERSION}* /dist/"
	docker run --rm -it nginx-ubuntu2604 /src/run-nginx-tests.sh 2>&1 | tee ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04.log
	xz --force ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04.log
	tar zcf nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04.tar.gz ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04/

build-ubuntu2604: buildkit-logunlimited
	mkdir -p nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04
	PKG_REL_DISTRIB=ubuntu26.04; \
	(set -x; \
	git config -l | sed -n '/^submodule\.[^.]*\.url/{s|^submodule\.||;s|\.url=|=|;p}' | sort; \
	git submodule status; \
	docker buildx build --progress plain --builder ${LOGUNLIMITED_BUILDER} --load \
		${DOCKER_NO_CACHE} \
		--build-arg OS_TYPE=ubuntu --build-arg OS_VERSION=26.04 \
		--build-arg PKG_REL_DISTRIB=$${PKG_REL_DISTRIB} \
		--build-arg PKG_VERSION=${PKG_VERSION} \
		--build-arg LUAJIT_DEB_VERSION=${LUAJIT_DEB_VERSION} \
		--build-arg LUAJIT_DEB_OS_ID=ubuntu26.04 \
		--build-arg MODSECURITY_DEB_VERSION=${MODSECURITY_DEB_VERSION} \
		--build-arg MODSECURITY_DEB_OS_ID=ubuntu26.04 \
		-t nginx-ubuntu2604 . \
	) 2>&1 | tee nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log && \
	xz --force nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu26.04/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log

run-ubuntu2604:
	docker run --rm -it nginx-ubuntu2604 bash

.PHONY: deb-ubuntu2604 build-ubuntu2604 run-ubuntu2604

# Ubuntu 25.10
deb-ubuntu2510: build-ubuntu2510
	docker run --rm -v ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10:/dist nginx-ubuntu2510 bash -c \
	"cp /src/*${PKG_VERSION}* /dist/"
	docker run --rm -it nginx-ubuntu2510 /src/run-nginx-tests.sh 2>&1 | tee ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10.log
	xz --force ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10.log
	tar zcf nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10.tar.gz ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10/

build-ubuntu2510: buildkit-logunlimited
	mkdir -p nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10
	PKG_REL_DISTRIB=ubuntu25.10; \
	(set -x; \
	git config -l | sed -n '/^submodule\.[^.]*\.url/{s|^submodule\.||;s|\.url=|=|;p}' | sort; \
	git submodule status; \
	docker buildx build --progress plain --builder ${LOGUNLIMITED_BUILDER} --load \
		${DOCKER_NO_CACHE} \
		--build-arg OS_TYPE=ubuntu --build-arg OS_VERSION=25.10 \
		--build-arg PKG_REL_DISTRIB=$${PKG_REL_DISTRIB} \
		--build-arg PKG_VERSION=${PKG_VERSION} \
		--build-arg LUAJIT_DEB_VERSION=${LUAJIT_DEB_VERSION} \
		--build-arg LUAJIT_DEB_OS_ID=ubuntu25.10 \
		--build-arg MODSECURITY_DEB_VERSION=${MODSECURITY_DEB_VERSION} \
		--build-arg MODSECURITY_DEB_OS_ID=ubuntu25.10 \
		-t nginx-ubuntu2510 . \
	) 2>&1 | tee nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log && \
	xz --force nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu25.10/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log

run-ubuntu2510:
	docker run --rm -it nginx-ubuntu2510 bash

.PHONY: deb-ubuntu2510 build-ubuntu2510 run-ubuntu2510

# Ubuntu 24.04
deb-ubuntu2404: build-ubuntu2404
	docker run --rm -v ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04:/dist nginx-ubuntu2404 bash -c \
	"cp /src/*${PKG_VERSION}* /dist/"
	docker run --rm -it nginx-ubuntu2404 /src/run-nginx-tests.sh 2>&1 | tee ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04.log
	xz --force ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04.log
	tar zcf nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04.tar.gz ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04/

build-ubuntu2404: buildkit-logunlimited
	mkdir -p nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04
	PKG_REL_DISTRIB=ubuntu24.04; \
	(set -x; \
	git config -l | sed -n '/^submodule\.[^.]*\.url/{s|^submodule\.||;s|\.url=|=|;p}' | sort; \
	git submodule status; \
	docker buildx build --progress plain --builder ${LOGUNLIMITED_BUILDER} --load \
		${DOCKER_NO_CACHE} \
		--build-arg OS_TYPE=ubuntu --build-arg OS_VERSION=24.04 \
		--build-arg PKG_REL_DISTRIB=$${PKG_REL_DISTRIB} \
		--build-arg PKG_VERSION=${PKG_VERSION} \
		--build-arg LUAJIT_DEB_VERSION=${LUAJIT_DEB_VERSION} \
		--build-arg LUAJIT_DEB_OS_ID=ubuntu24.04 \
		--build-arg MODSECURITY_DEB_VERSION=${MODSECURITY_DEB_VERSION} \
		--build-arg MODSECURITY_DEB_OS_ID=ubuntu24.04 \
		-t nginx-ubuntu2404 . \
	) 2>&1 | tee nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log && \
	xz --force nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu24.04/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log

run-ubuntu2404:
	docker run --rm -it nginx-ubuntu2404 bash

.PHONY: deb-ubuntu2404 build-ubuntu2404 run-ubuntu2404

# Ubuntu 22.04
deb-ubuntu2204: build-ubuntu2204
	docker run --rm -v ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04:/dist nginx-ubuntu2204 bash -c \
	"cp /src/*${PKG_VERSION}* /dist/"
	docker run --rm -it nginx-ubuntu2204 /src/run-nginx-tests.sh 2>&1 | tee ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04.log
	xz --force ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04.log
	tar zcf nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04.tar.gz ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04/

build-ubuntu2204: buildkit-logunlimited
	mkdir -p nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04
	PKG_REL_DISTRIB=ubuntu22.04; \
	(set -x; \
	git config -l | sed -n '/^submodule\.[^.]*\.url/{s|^submodule\.||;s|\.url=|=|;p}' | sort; \
	git submodule status; \
	docker buildx build --progress plain --builder ${LOGUNLIMITED_BUILDER} --load \
		${DOCKER_NO_CACHE} \
		--build-arg OS_TYPE=ubuntu --build-arg OS_VERSION=22.04 \
		--build-arg PKG_REL_DISTRIB=$${PKG_REL_DISTRIB} \
		--build-arg PKG_VERSION=${PKG_VERSION} \
		--build-arg LUAJIT_DEB_VERSION=${LUAJIT_DEB_VERSION} \
		--build-arg LUAJIT_DEB_OS_ID=ubuntu22.04 \
		--build-arg MODSECURITY_DEB_VERSION=${MODSECURITY_DEB_VERSION} \
		--build-arg MODSECURITY_DEB_OS_ID=ubuntu22.04 \
		-t nginx-ubuntu2204 . \
	) 2>&1 | tee nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log && \
	xz --force nginx-${PKG_VERSION}-${PKG_REL_PREFIX}ubuntu22.04/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log

run-ubuntu2204:
	docker run --rm -it nginx-ubuntu2204 bash

.PHONY: deb-ubuntu2204 build-ubuntu2204 run-ubuntu2204

# Debian 12
deb-debian12: build-debian12
	docker run --rm -v ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian12:/dist nginx-debian12 bash -c \
	"cp /src/*${PKG_VERSION}* /dist/"
	docker run --rm -it nginx-debian12 /src/run-nginx-tests.sh 2>&1 | tee ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian12/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}debian12.log
	xz --force ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian12/nginx-tests-${PKG_VERSION}-${PKG_REL_PREFIX}debian12.log
	tar zcf nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian12.tar.gz ./nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian12/

build-debian12: buildkit-logunlimited
	mkdir -p nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian12
	PKG_REL_DISTRIB=debian12; \
	(set -x; \
	git config -l | sed -n '/^submodule\.[^.]*\.url/{s|^submodule\.||;s|\.url=|=|;p}' | sort; \
	git submodule status; \
	docker buildx build --progress plain --builder ${LOGUNLIMITED_BUILDER} --load \
		${DOCKER_NO_CACHE} \
		--build-arg OS_TYPE=debian --build-arg OS_VERSION=12 \
		--build-arg PKG_REL_DISTRIB=$${PKG_REL_DISTRIB} \
		--build-arg PKG_VERSION=${PKG_VERSION} \
		--build-arg LUAJIT_DEB_VERSION=${LUAJIT_DEB_VERSION} \
		--build-arg LUAJIT_DEB_OS_ID=debian12 \
		--build-arg MODSECURITY_DEB_VERSION=${MODSECURITY_DEB_VERSION} \
		--build-arg MODSECURITY_DEB_OS_ID=debian12 \
		-t nginx-debian12 . \
	) 2>&1 | tee nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian12/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log && \
	xz --force nginx-${PKG_VERSION}-${PKG_REL_PREFIX}debian12/nginx_${PKG_VERSION}-${PKG_REL_PREFIX}${PKG_REL_DISTRIB}.build.log

run-debian12:
	docker run --rm -it nginx-debian12 bash

.PHONY: deb-debian12 run-debian12 build-debian12 deb-ubuntu2204

buildkit-logunlimited:
	if ! docker buildx inspect logunlimited 2>/dev/null; then \
		docker buildx create --bootstrap --name ${LOGUNLIMITED_BUILDER} \
			--driver-opt env.BUILDKIT_STEP_LOG_MAX_SIZE=-1 \
			--driver-opt env.BUILDKIT_STEP_LOG_MAX_SPEED=-1; \
	fi

exec:
	docker exec -it $$(docker ps -q) bash

.PHONY: buildkit-logunlimited exec
