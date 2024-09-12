From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gmqtt: init at 0.6.16
Date: Thu, 12 Sep 2024 13:59:36 +0000
Message-ID: <316848.rc1756933718@nixpkgs.nixlore.dev>
In-Reply-To: <316848.patch.d44a1cec7b43@nixpkgs.nixlore.dev>
References: <316848@nixpkgs.nixlore.dev> <316848.patch.d44a1cec7b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316848#discussion_r1756933718
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gmqtt/default.nix b/pkgs/development/python-modules/gmqtt/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "gmqtt";
> +  version = "0.6.16";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-3dH9wcauYE50N3z3DpnwZ+V5wDwccaas1JThmek7f6Q=";

```suggestion
    hash = "sha256-3dH9wcauYE50N3z3DpnwZ+V5wDwccaas1JThmek7f6Q=";
```
nitpick
