From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Fri, 04 Jul 2025 07:02:10 +0000
Message-ID: <420437.rc2184576352@nixpkgs.nixlore.dev>
In-Reply-To: <420437.rc2181129283@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.rc2181129283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2184576352
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ezodf/default.nix b/pkgs/development/python-modules/ezodf/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lxml,
> +  unittestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ezodf";
> +  version = "0.3.2";
> +  format = "setuptools";

> Should I change all of them back to `pyproject = true;`?

If the project builds with `pyproject = true`, do use it please.
