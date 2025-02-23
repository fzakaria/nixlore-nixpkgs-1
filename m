From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Sun, 23 Feb 2025 22:35:50 +0000
Message-ID: <384329.rc1966913092@nixpkgs.nixlore.dev>
In-Reply-To: <384329.patch.68503547dfdc@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.patch.68503547dfdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1966913092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,46 @@
> +{
> +  buildPythonPackage,
> +  fetchFromGitea,
> +  lib,
> +  pytestCheckHook,
> +  setuptools,
> +  setuptools-scm,

Please, sort the inputs by order of apparition (and put `lib` at the top).
