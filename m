From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pykeepass: 4.0.6 -> 4.0.7
Date: Tue, 05 Mar 2024 06:35:42 +0000
Message-ID: <293412.rc1512199683@nixpkgs.nixlore.dev>
In-Reply-To: <293412.patch.c4a4b9dd88a6@nixpkgs.nixlore.dev>
References: <293412@nixpkgs.nixlore.dev> <293412.patch.c4a4b9dd88a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293412#discussion_r1512199683
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
> @@ -1,32 +1,50 @@
> [...]
> +
>    propagatedBuildInputs = [
> -    lxml pycryptodomex construct
> -    argon2-cffi python-dateutil
> +    argon2-cffi
> +    construct
> +    lxml
> +    pycryptodomex

```suggestion
    pycryptodomex
    setuptools
```
