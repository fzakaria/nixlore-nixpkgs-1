From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] act: 0.2.66 -> 0.2.67
Date: Sun, 22 Sep 2024 13:00:53 +0000
Message-ID: <343620.rc1770549703@nixpkgs.nixlore.dev>
In-Reply-To: <343620.patch.9bfcb3b9836d@nixpkgs.nixlore.dev>
References: <343620@nixpkgs.nixlore.dev> <343620.patch.9bfcb3b9836d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343620#discussion_r1770549703
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
> @@ -1,20 +1,21 @@
> [...]
> -, buildGoModule
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildGoModule,
>  }:
>  
>  buildGoModule rec {

Would you like to define `version` to remove this `rec` keyword? (ref: https://nix.dev/guides/best-practices#recursive-attribute-set-rec)
