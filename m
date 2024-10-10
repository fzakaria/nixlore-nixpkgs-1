From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttop: 1.2.8 -> 1.5.2
Date: Thu, 10 Oct 2024 09:33:19 +0000
Message-ID: <347577.rc1795062809@nixpkgs.nixlore.dev>
In-Reply-To: <347577.patch.ac8c2c28b33b@nixpkgs.nixlore.dev>
References: <347577@nixpkgs.nixlore.dev> <347577.patch.ac8c2c28b33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347577#discussion_r1795062809
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttop/package.nix b/pkgs/by-name/tt/ttop/package.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.5.2";
>  
>    src = fetchFromGitHub {
>      owner = "inv2004";
>      repo = "ttop";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-QMUrA3OjxlDa1OxptJL7T3SPDTzSwVz6zz+ueh9eovM=";
> +    hash = "sha256-4jkVNfyEJ3CdCVe9z+bfj/63AU+HhNYgH4OEj1rl9Xo=";

I got:
```
error: hash mismatch in fixed-output derivation '/nix/store/cr1c7ay8ybglr11fq2xf1kqk8i6vjilp-source.drv':
         specified: sha256-4jkVNfyEJ3CdCVe9z+bfj/63AU+HhNYgH4OEj1rl9Xo=
            got:    sha256-/rs5JjTXxptVHXL3fY8qP6Be3r5N871CEbUH7w6zx4A=
```
But CI is happy...
