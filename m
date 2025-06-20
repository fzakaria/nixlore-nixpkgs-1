From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:17:36 +0000
Message-ID: <418218.rc2159409334@nixpkgs.nixlore.dev>
In-Reply-To: <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159409334
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -65,8 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> -    export HOME=$(mktemp -d)

Doesn't yarn put some files into `$HOME` that we don't want to have end up in the output and this makes sure of that? This might quite possibly be outdated information, if so feel free to ignore.
