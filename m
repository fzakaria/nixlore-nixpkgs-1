From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cmsis-svd: 0.4 -> 0.4-unstable-2024-01-25
Date: Fri, 26 Jul 2024 08:59:56 +0000
Message-ID: <330123.rc1692738524@nixpkgs.nixlore.dev>
In-Reply-To: <330123.patch.0b3345ed486c@nixpkgs.nixlore.dev>
References: <330123@nixpkgs.nixlore.dev> <330123.patch.0b3345ed486c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330123#discussion_r1692738524
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-svd/default.nix b/pkgs/development/python-modules/cmsis-svd/default.nix
> @@ -2,33 +2,43 @@
> [...]
> -    owner = "posborne";
> -    repo = pname;
> -    rev = "python-${version}";
> -    sha256 = "01f2z01gqgx0risqnbrlaqj49fmly30zbwsf7rr465ggnl2c04r0";
> +    owner = "cmsis-svd";
> +    repo = "cmsis-svd";
> +    rev = "38d21d30abd0d4c2f34fd79d83b34392ed4bb7a3";
> +    sha256 = "sha256-lFA0sNHVj4a4+EwOTmFUbM/nhmzJ4mx4GvT6Ykutakk=";

```suggestion
    hash = "sha256-lFA0sNHVj4a4+EwOTmFUbM/nhmzJ4mx4GvT6Ykutakk=";
```
