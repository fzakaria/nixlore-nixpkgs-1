From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sile: 0.14.17 -> 0.15.5
Date: Mon, 04 Nov 2024 11:17:44 +0000
Message-ID: <353607.rc1827571336@nixpkgs.nixlore.dev>
In-Reply-To: <353607.rc1827543760@nixpkgs.nixlore.dev>
References: <353607@nixpkgs.nixlore.dev> <353607.rc1827543760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353607#discussion_r1827571336
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -0,0 +1,181 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchzip,

I'm a bit puzzled what the issue with ZST is here and why my version was tripping up. It seems to work fine [in the Libertinus font package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/libertinus/default.nix).
