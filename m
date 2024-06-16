From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] iniparser: 4.1 -> 4.2.3
Date: Sun, 16 Jun 2024 20:31:00 +0000
Message-ID: <320349.rc1641974030@nixpkgs.nixlore.dev>
In-Reply-To: <320349.patch.5eca71cb6dbb@nixpkgs.nixlore.dev>
References: <320349@nixpkgs.nixlore.dev> <320349.patch.5eca71cb6dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320349#discussion_r1641974030
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/iniparser/default.nix b/pkgs/development/libraries/iniparser/default.nix
> @@ -1,51 +1,79 @@
> -{ lib, stdenv, fetchFromGitHub }:
> +{ lib

Since the file has been almost completely rewritten, would it make sense to reformat it using `nixfmt-rfc-style` ?
