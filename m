From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.19 -> 0.4.20
Date: Mon, 13 Nov 2023 23:36:15 +0000
Message-ID: <265417.rc1391814490@nixpkgs.nixlore.dev>
In-Reply-To: <265417.patch.33de75c3670d@nixpkgs.nixlore.dev>
References: <265417@nixpkgs.nixlore.dev> <265417.patch.33de75c3670d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265417#discussion_r1391814490
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -95,7 +95,7 @@ let
>      "absl_py"
>      "astor_archive"
>      "astunparse_archive"
> -    "boringssl"
> +    # "boringssl"

```suggestion
```
let's just remove this line
