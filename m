From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: recommendations for multi-versioned packages
Date: Thu, 29 Feb 2024 03:39:02 +0000
Message-ID: <292214.rc1506953665@nixpkgs.nixlore.dev>
In-Reply-To: <292214.patch.8032bb617394@nixpkgs.nixlore.dev>
References: <292214@nixpkgs.nixlore.dev> <292214.patch.8032bb617394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292214#discussion_r1506953665
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -118,3 +118,83 @@ $ ./pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh master
> [...]
> +```
> +
> +```nix
> +# pkgs/tools/foo/default.nix
> +{
> +  stdenv
> +}: {
> +  foo_1 = stdenv.mkDerivation { /* ... */  };

```suggestion
  foo_1 = stdenv.mkDerivation { /* ... */ };
```
