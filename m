From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Mon, 23 Dec 2024 03:32:11 +0000
Message-ID: <365111.rc1895201980@nixpkgs.nixlore.dev>
In-Reply-To: <365111.patch.9c8741fe878d@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.patch.9c8741fe878d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1895201980
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybcj/default.nix b/pkgs/development/python-modules/pybcj/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  meta = {
> +    homepage = "https://codeberg.org/miurahr/pybcj";
> +    description = "BCJ(Branch-Call-Jump) filter for python";

```suggestion
    description = "BCJ (Branch-Call-Jump) filter for Python";
```
