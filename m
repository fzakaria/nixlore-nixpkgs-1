From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.commitizen: Add library along with binary
Date: Wed, 24 Jul 2024 18:50:14 +0000
Message-ID: <329638.rc1690282945@nixpkgs.nixlore.dev>
In-Reply-To: <329638.rc1690149644@nixpkgs.nixlore.dev>
References: <329638@nixpkgs.nixlore.dev> <329638.rc1690149644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329638#discussion_r1690282945
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
> @@ -9,7 +9,7 @@
>  , testers
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonPackage rec {

Done in https://github.com/NixOS/nixpkgs/pull/329638/commits/3b1b6a1d40413af633271c63b18af26152623652
