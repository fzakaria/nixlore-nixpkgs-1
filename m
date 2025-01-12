From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pylibjpeg-libjpeg: enable tests
Date: Sun, 12 Jan 2025 21:39:05 +0000
Message-ID: <330028.rc1912542176@nixpkgs.nixlore.dev>
In-Reply-To: <330028.rc1912419541@nixpkgs.nixlore.dev>
References: <330028@nixpkgs.nixlore.dev> <330028.rc1912419541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330028#discussion_r1912542176
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg-libjpeg/default.nix
> @@ -8,47 +8,62 @@
> [...]
>  }:
>  
> -buildPythonPackage rec {
> -  pname = "pylibjpeg-libjpeg";
> -  version = "2.3.0";
> -  pyproject = true;
> +let
> +  self = buildPythonPackage rec {

`rec` removed.
