From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] owncloud-client-nautilus: init at 5.0.0
Date: Sat, 03 Aug 2024 12:48:55 +0000
Message-ID: <329209.rc1702751157@nixpkgs.nixlore.dev>
In-Reply-To: <329209.patch.9da69f907e36@nixpkgs.nixlore.dev>
References: <329209@nixpkgs.nixlore.dev> <329209.patch.9da69f907e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329209#discussion_r1702751157
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owncloud-client-nautilus/package.nix b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
> @@ -0,0 +1,31 @@
> +{ python3, fetchFromGitHub, nautilus-python, stdenv, lib }:
> +stdenv.mkDerivation rec {

Use `python3Packages.buildPythonApplication`; build with `cmake`
