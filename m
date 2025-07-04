From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: extend module tests
Date: Fri, 04 Jul 2025 21:46:31 +0000
Message-ID: <422485.rc2186135388@nixpkgs.nixlore.dev>
In-Reply-To: <422485.patch.76af9af8547c@nixpkgs.nixlore.dev>
References: <422485@nixpkgs.nixlore.dev> <422485.patch.76af9af8547c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422485#discussion_r2186135388
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/drupal.nix b/nixos/tests/drupal.nix
> @@ -1,27 +1,83 @@
>  { lib, ... }:
>  
> -{
> +rec {

would it be a big effort to get rid of `rec`?
