From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Mon, 01 Jan 2024 15:59:18 +0000
Message-ID: <278003.rc1439050672@nixpkgs.nixlore.dev>
In-Reply-To: <278003.rc1438961720@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev> <278003.rc1438961720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#discussion_r1439050672
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysqlite3/default.nix b/pkgs/development/python-modules/pysqlite3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, sqlite
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pysqlite3";
> +  version = "0.5.2";
> +
> +  src = fetchPypi {

From my experience, it is common for pypi uploads to miss sources for tests and documentation, so I default to GitHub tarballs.

And git is better idea of `source` than `derivative tarball on pypi`, imho.
