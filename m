From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluffychat: 1.18.0 -> 1.20.0
Date: Tue, 30 Apr 2024 19:57:24 +0000
Message-ID: <308079.rc1585459811@nixpkgs.nixlore.dev>
In-Reply-To: <308079.patch.9ca7f5396657@nixpkgs.nixlore.dev>
References: <308079@nixpkgs.nixlore.dev> <308079.patch.9ca7f5396657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308079#discussion_r1585459811
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlcipher_flutter_libs/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv
> +, fetchurl
> +}:
> +
> +{ version, src, ... }:

Use RFC format style for parameters?
