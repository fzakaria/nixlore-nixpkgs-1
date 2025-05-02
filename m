From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 16:15:40 +0000
Message-ID: <386514.rc2071848352@nixpkgs.nixlore.dev>
In-Reply-To: <386514.patch.cc85fcc1a199@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.patch.cc85fcc1a199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2071848352
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
> @@ -142,6 +145,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    checkPhase = ''
>      runHook preCheck
> +    GTK_A11Y=none \
> +    HOME=$(mktemp -d) \

this is the [`writableTmpDirAsHomeHook`](https://nixos.org/manual/nixpkgs/unstable/#common-issues)
