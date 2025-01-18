From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Sat, 18 Jan 2025 14:24:37 +0000
Message-ID: <365111.rc1921077603@nixpkgs.nixlore.dev>
In-Reply-To: <365111.patch.01b682fe8d7c@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.patch.01b682fe8d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1921077603
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pyppmd,
> +  pyzstd,
> +  setuptools,
> +  setuptools-scm,
> +  texttable,
> +}:
> +
> +buildPythonPackage rec {

I think packages that are both libraries and applications should get a top-level package with the same name that uses `toPythonApplication`.
