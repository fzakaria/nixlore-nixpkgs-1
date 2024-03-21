From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Thu, 21 Mar 2024 01:07:30 +0000
Message-ID: <297434.rc1533114072@nixpkgs.nixlore.dev>
In-Reply-To: <297434.rc1533057892@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.rc1533057892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1533114072
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +with import ../lib/testing-python.nix { inherit system pkgs; };
> +
> +let
> +  inherit (pkgs) lib;
> +
> +  tests = {
> +    default = {

This pr is working in progress. The module cannot work correctly now.
