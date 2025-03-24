From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litemapy: 0.7.2b0 -> 0.10.0b0
Date: Mon, 24 Mar 2025 04:53:26 +0000
Message-ID: <392583.rc2009455840@nixpkgs.nixlore.dev>
In-Reply-To: <392583.patch.8b63126c0be5@nixpkgs.nixlore.dev>
References: <392583@nixpkgs.nixlore.dev> <392583.patch.8b63126c0be5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392583#discussion_r2009455840
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litemapy/default.nix b/pkgs/development/python-modules/litemapy/default.nix
> @@ -3,21 +3,25 @@
> [...]
> +  typing-extensions,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "litemapy";
> -  version = "0.7.2b0";
> +  version = "0.10.0b0";
>    format = "setuptools";

Can you migrate to `format = "pyproject"` with `build-system = [ setuptools ]`
