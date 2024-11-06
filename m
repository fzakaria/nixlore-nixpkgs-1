From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Wed, 06 Nov 2024 21:05:39 +0000
Message-ID: <284857.rc1831707534@nixpkgs.nixlore.dev>
In-Reply-To: <284857.rc1498402041@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev> <284857.rc1498402041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#discussion_r1831707534
X-GitHub-Login: NickCao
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

Yeah since everyone seems to have different opinions on the ` REMOTE_DEV_SERVER_USE_SELF_CONTAINED_LIBS` situation, let's bring the fontconfig fix in first.
