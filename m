From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] todoman: 4.4.0 -> 4.5.0
Date: Mon, 14 Oct 2024 08:11:10 +0000
Message-ID: <347956.rc1798956371@nixpkgs.nixlore.dev>
In-Reply-To: <347956.patch.57e033c7d1eb@nixpkgs.nixlore.dev>
References: <347956@nixpkgs.nixlore.dev> <347956.patch.57e033c7d1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347956#discussion_r1798956371
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-click/default.nix b/pkgs/development/python-modules/sphinx-click/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-click";
> +  version = "6.0.0";
> +  pyproject = true;
> +
> +  build-system = [
> +    setuptools-scm

```suggestion
    setuptools
```
