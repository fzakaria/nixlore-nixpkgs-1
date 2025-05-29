From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openscad-unstable: 2025-02-07 -> 2025-05-17
Date: Thu, 29 May 2025 14:10:39 +0000
Message-ID: <409444.rc2114062243@nixpkgs.nixlore.dev>
In-Reply-To: <409444.rc2113999608@nixpkgs.nixlore.dev>
References: <409444@nixpkgs.nixlore.dev> <409444.rc2113999608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409444#discussion_r2114062243
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -135,12 +133,25 @@ clangStdenv.mkDerivation rec {
> [...]
> +
>    postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
>      mkdir $out/Applications
>      mv $out/bin/*.app $out/Applications
>      rmdir $out/bin
>    '';
>  
> +  preCheck = ''

Weird, can you point to some tests that were failing?
