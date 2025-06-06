From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xsimd: 13.0.0 -> 13.2.0
Date: Fri, 06 Jun 2025 07:50:55 +0000
Message-ID: <414349.rc2131698865@nixpkgs.nixlore.dev>
In-Reply-To: <414349.patch.5326d831ee9b@nixpkgs.nixlore.dev>
References: <414349@nixpkgs.nixlore.dev> <414349.patch.5326d831ee9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414349#discussion_r2131698865
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xsimd/package.nix b/pkgs/by-name/xs/xsimd/package.nix
> @@ -2,48 +2,35 @@
> [...]
>    doctest,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "xsimd";
> -  version = "13.0.0";
> +  version = "13.2.0";
> +

I don't mind too much both new lines added, but I'd put them in a commit:

```
xsimd: add a few new lines.
```
