From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime4k: init at 4.0.1
Date: Wed, 13 Dec 2023 22:05:19 +0000
Message-ID: <273830.rc1425933651@nixpkgs.nixlore.dev>
In-Reply-To: <273830.rc1425164971@nixpkgs.nixlore.dev>
References: <273830@nixpkgs.nixlore.dev> <273830.rc1425164971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273830#discussion_r1425933651
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anime4k/package.nix b/pkgs/by-name/an/anime4k/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, runCommandLocal
> +, fetchFromGitHub
> +}:
> +
> +runCommandLocal "anime4k"

> why tho? we're just copying files from git to $out.

I would buy such arguments years ago, **before** the advent of API changes on Nixpkgs fetchers that broke all `pkgs/data/fonts` and required to rewrite them in `stdenvNoCC.mkDerivation`.

Will we wait the next breakage?

Also, anyone can understand a `stdenvNoCC.mkDerivation` expression. And being understandable is better than being better.
