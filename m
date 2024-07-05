From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cpe: init at 1.2.1
Date: Fri, 05 Jul 2024 09:21:21 +0000
Message-ID: <324744.rc1666567651@nixpkgs.nixlore.dev>
In-Reply-To: <324744.patch.6f80b637fb6c@nixpkgs.nixlore.dev>
References: <324744@nixpkgs.nixlore.dev> <324744.patch.6f80b637fb6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324744#discussion_r1666567651
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cpe/default.nix b/pkgs/development/python-modules/cpe/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  # no test
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Common platform enumeration for python";
> +    homepage = "https://github.com/nilp0inter/cpe";
> +    license = lib.licenses.gpl3;

See https://github.com/nilp0inter/cpe/blob/develop/setup.py#L30

```suggestion
    license = lib.licenses.lgpl3Only;
```
