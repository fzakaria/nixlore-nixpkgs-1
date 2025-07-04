From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch-memlab: init at 0.3.0
Date: Fri, 04 Jul 2025 08:27:48 +0000
Message-ID: <421806.rc2184725561@nixpkgs.nixlore.dev>
In-Reply-To: <421806.patch.af6922a69c39@nixpkgs.nixlore.dev>
References: <421806@nixpkgs.nixlore.dev> <421806.patch.af6922a69c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421806#discussion_r2184725561
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/calmsize/default.nix b/pkgs/development/python-modules/calmsize/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  fetchFromGitHub,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "calmsize";
> +  version = "0.1.3";
> +

Also `pyproject = true;` and `build-system = [ setuptools ];`?
