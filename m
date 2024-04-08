From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 12:38:29 +0000
Message-ID: <299429.rc1555760857@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1555712225@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1555712225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555760857
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqliteschema/default.nix b/pkgs/development/python-modules/sqliteschema/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, typepy
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sqliteschema";
> +  version = "1.4.0";
> +  format = "pyproject";

Fixed in https://github.com/NixOS/nixpkgs/pull/299429/commits/001199d43fccf1c718ba26c989cd5793b4426861
