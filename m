From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Tue, 30 Jul 2024 21:13:52 +0000
Message-ID: <331157.rc1697603580@nixpkgs.nixlore.dev>
In-Reply-To: <331157@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1697603580
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywebcopy/package.nix b/pkgs/by-name/py/pywebcopy/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {
> +  pname = "pywebcopy";
> +  version = "7.0.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {

fetching from repo ( eg github) is preferred as published artifacts often don't include  tests
