From: "freyacodes" <freyacodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrive: init at 0.10.0
Date: Sat, 03 Feb 2024 12:39:50 +0000
Message-ID: <285894.rc1477059952@nixpkgs.nixlore.dev>
In-Reply-To: <285894.rc1476860605@nixpkgs.nixlore.dev>
References: <285894@nixpkgs.nixlore.dev> <285894.rc1476860605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285894#discussion_r1477059952
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skrive/package.nix b/pkgs/by-name/sk/skrive/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +, stdenv
> +, fetchgit
> +, buildGoModule
> +}:
> +
> +buildGoModule rec {
> +  name = "skrive";
> +  version = "v0.5.0";

Thanks, that makes more sense
