From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 20:56:12 +0000
Message-ID: <600199.rc4879097056@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.c27e2aaa4449@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.c27e2aaa4449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4879097056
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210205612.aH0EsZhKD_5RUaoLPKCRz4JaQuHNvk6RQsF4A9fe7nY@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  build-system = [
> +    cython
> +    mpi4py
> +    numpy
> +    setuptools
> +    wheel
> +  ];
> +  dependencies = [

```suggestion
  ];
  
  dependencies = [
```
Now there’s an empty line in between. Whether you like it or not. You'll do it or you can't this pr merged.
