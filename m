From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:38:47 +0000
Message-ID: <418218.rc2159434511@nixpkgs.nixlore.dev>
In-Reply-To: <418218.rc2159409334@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.rc2159409334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159434511
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -65,8 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> -    export HOME=$(mktemp -d)

It builds without and I didn't see any error messages.
