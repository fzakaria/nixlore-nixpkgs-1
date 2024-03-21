From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Thu, 21 Mar 2024 00:55:05 +0000
Message-ID: <297434.rc1533106708@nixpkgs.nixlore.dev>
In-Reply-To: <297434.rc1533057892@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev> <297434.rc1533057892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1533106708
X-GitHub-Login: lucasew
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

BTW the test is stuck here. Over 15 minutes without any news.
