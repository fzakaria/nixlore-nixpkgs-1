From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnlpy: init at 0.1.5
Date: Sat, 27 Jan 2024 17:38:01 +0000
Message-ID: <281134.rc1468539562@nixpkgs.nixlore.dev>
In-Reply-To: <281134.patch.5588cd1dfeca@nixpkgs.nixlore.dev>
References: <281134@nixpkgs.nixlore.dev> <281134.patch.5588cd1dfeca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281134#discussion_r1468539562
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgnlpy/default.nix b/pkgs/development/python-modules/wgnlpy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, cryptography
> +, pyroute2
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "wgnlpy";
> +  version = "0.1.5";
> +  format = "pyproject";

Should be `pyproject = true;` now (see https://github.com/NixOS/nixpkgs/commit/39c64e232328e09284c766d2b56f2d680e511d41).
