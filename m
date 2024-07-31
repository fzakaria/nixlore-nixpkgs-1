From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebcopy: init at 7.0.2
Date: Wed, 31 Jul 2024 09:18:57 +0000
Message-ID: <331157.rc1698190233@nixpkgs.nixlore.dev>
In-Reply-To: <331157.rc1697603580@nixpkgs.nixlore.dev>
References: <331157@nixpkgs.nixlore.dev> <331157.rc1697603580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331157#discussion_r1698190233
X-GitHub-Login: D3vil0p3r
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

@kirillrdy I also used the GitHub source but setup.py does not include tests. So I would keep `fetchPypi`.
