From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leftwm-theme: init at 0.1.2, leftwm-config: init at 0-unstable-2024-03-23
Date: Fri, 07 Jun 2024 06:19:27 +0000
Message-ID: <317805.rc1630700100@nixpkgs.nixlore.dev>
In-Reply-To: <317805.patch.8f8d42c893e8@nixpkgs.nixlore.dev>
References: <317805@nixpkgs.nixlore.dev> <317805.patch.8f8d42c893e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317805#discussion_r1630700100
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leftwm-config/package.nix b/pkgs/by-name/le/leftwm-config/package.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {

I believe this `rec` is unused anymore
