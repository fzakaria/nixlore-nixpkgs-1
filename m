From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Wed, 21 Feb 2024 22:47:42 +0000
Message-ID: <284857.rc1498406082@nixpkgs.nixlore.dev>
In-Reply-To: <284857.rc1498402041@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev> <284857.rc1498402041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#discussion_r1498406082
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch b/pkgs/applications/editors/jetbrains/patches/jetbrains-remote-dev.patch
> @@ -1,17 +1,36 @@
> [...]
>   fi
>  
> +-if [ $REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS -eq 1 ]; then
>  +REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS=0
>  +
> - if [ $REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS -eq 1 ]; then
> ++if false; then
>     SELFCONTAINED_LIBS="$REMOTE_DEV_SERVER_DIR/selfcontained/lib"

In some IDEs (rust-rover, if I recall correctly) the variable `REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS` is named differently. So I avoided mentioning the variable name on line 24.
