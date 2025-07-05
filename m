From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: extend module tests
Date: Sat, 05 Jul 2025 15:57:06 +0000
Message-ID: <422485.rc2187402427@nixpkgs.nixlore.dev>
In-Reply-To: <422485.rc2186135388@nixpkgs.nixlore.dev>
References: <422485@nixpkgs.nixlore.dev> <422485.rc2186135388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422485#discussion_r2187402427
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/drupal.nix b/nixos/tests/drupal.nix
> @@ -1,27 +1,83 @@
>  { lib, ... }:
>  
> -{
> +rec {

Fixed in the new push. I replaced it with the `let` `in` pattern and an `inherit` call. The tests run and appear to work the same as before.
