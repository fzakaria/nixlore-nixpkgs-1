From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-pkg-config: init at 0.1.0
Date: Fri, 07 Aug 2026 15:12:35 +0000
Message-ID: <411341.rc3736754751@nixpkgs.nixlore.dev>
In-Reply-To: <411341.patch.d3793b46a6e7@nixpkgs.nixlore.dev>
References: <411341@nixpkgs.nixlore.dev> <411341.patch.d3793b46a6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411341#discussion_r3736754751
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-pkg-config/default.nix b/pkgs/development/python-modules/colcon-pkg-config/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pytestCheckHook,
> +  setuptools,
> +  scspell,
> +  writableTmpDirAsHomeHook,
> +  flake8,
> +}:
> +
> +buildPythonPackage rec {

Can be switched to use `finalAttrs`
