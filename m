From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Tue, 12 Mar 2024 06:11:27 +0000
Message-ID: <295211.rc1520904960@nixpkgs.nixlore.dev>
In-Reply-To: <295211.patch.bfd311ab665d@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev> <295211.patch.bfd311ab665d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#discussion_r1520904960
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +}:
> +
> +let

no need for `let` here, `rec` is more readable and consistent with the rest of nixpkgs
