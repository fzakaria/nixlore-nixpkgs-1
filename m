From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: adjust meta descriptions to avoid definite or indefinite articles
Date: Thu, 05 Jun 2025 00:05:52 +0000
Message-ID: <414083.rc2127656008@nixpkgs.nixlore.dev>
In-Reply-To: <414083.r2898436643@nixpkgs.nixlore.dev>
References: <414083@nixpkgs.nixlore.dev> <414083.r2898436643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414083#discussion_r2127656008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ck/ckdl/package.nix b/pkgs/by-name/ck/ckdl/package.nix
> @@ -59,7 +59,7 @@ pkgs.stdenv.mkDerivation {
>    '';
>  
>    meta = {
> -    description = "ckdl is a C (C11) library that implements reading and writing the KDL Document Language.";
> +    description = "ckdl is a C (C11) library that implements reading and writing the KDL Document Language";

```suggestion
    description = "C (C11) library that implements reading and writing the KDL Document Language";
```
> `meta.description` must not start with the package name.
