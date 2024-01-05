From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klocalizer: init at 4.5.1
Date: Fri, 05 Jan 2024 18:07:43 +0000
Message-ID: <278970.rc1443204202@nixpkgs.nixlore.dev>
In-Reply-To: <278970.patch.5fd3c977f8e3@nixpkgs.nixlore.dev>
References: <278970@nixpkgs.nixlore.dev> <278970.patch.5fd3c977f8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278970#discussion_r1443204202
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klocalizer/package.nix b/pkgs/by-name/kl/klocalizer/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, python3Packages
> +}:
> +
> +let
> +  version = "4.5.1";

Personal nit: I like to let-block pname, version and src.
It is useful because changelog usually points to src.rev.
