From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.htmllistparse: init at 0.6.1
Date: Wed, 08 Nov 2023 16:19:19 +0000
Message-ID: <266267.rc1386885770@nixpkgs.nixlore.dev>
In-Reply-To: <266267.patch.d0ca316cd522@nixpkgs.nixlore.dev>
References: <266267@nixpkgs.nixlore.dev> <266267.patch.d0ca316cd522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266267#discussion_r1386885770
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmllistparse/default.nix b/pkgs/development/python-modules/htmllistparse/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "htmllistparse";
> +  version = "0.6.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-bcimvwPIQ7nTJYQ6JqI1GnlbVzzZKiybgnFiEBnGQII=";

```suggestion
    hash = "sha256-bcimvwPIQ7nTJYQ6JqI1GnlbVzzZKiybgnFiEBnGQII=";
```
https://nixos.org/manual/nixpkgs/unstable/#fetchurl
