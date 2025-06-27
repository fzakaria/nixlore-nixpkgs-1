From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] py-wacz: init at 0.5.0
Date: Fri, 27 Jun 2025 08:09:37 +0000
Message-ID: <420437.rc2171153477@nixpkgs.nixlore.dev>
In-Reply-To: <420437.patch.b96dd66941fa@nixpkgs.nixlore.dev>
References: <420437@nixpkgs.nixlore.dev> <420437.patch.b96dd66941fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420437#discussion_r2171153477
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cdxj-indexer/default.nix b/pkgs/development/python-modules/cdxj-indexer/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  multipart,
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cdxj-indexer";
> +  version = "1.4.6";
> +  pyproject = true;

The package does not have `pyproject.toml` only `setup.py` exists.

Specify `format = "setuptools";` instead.
