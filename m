From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/send: init
Date: Sat, 26 Oct 2024 04:26:14 +0000
Message-ID: <351255.rc1817683825@nixpkgs.nixlore.dev>
In-Reply-To: <351255.r2397047063@nixpkgs.nixlore.dev>
References: <351255@nixpkgs.nixlore.dev> <351255.r2397047063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351255#discussion_r1817683825
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/send/package.nix b/pkgs/by-name/se/send/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,
> +  nodejs,
> +}:
> +
> +buildNpmPackage rec {

you could add `nixosTests` in this file.
