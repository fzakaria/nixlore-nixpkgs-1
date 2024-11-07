From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.oddsprout: 0.1.0 -> 0.1.1
Date: Thu, 07 Nov 2024 22:09:35 +0000
Message-ID: <354313.rc1833433008@nixpkgs.nixlore.dev>
In-Reply-To: <354313.patch.61098d62851f@nixpkgs.nixlore.dev>
References: <354313@nixpkgs.nixlore.dev> <354313.patch.61098d62851f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354313#discussion_r1833433008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oddsprout/default.nix b/pkgs/development/python-modules/oddsprout/default.nix
> @@ -19,8 +20,19 @@ buildPythonPackage rec {
>      hash = "sha256-k5/mBoW4PxGUbkwaZyHgS3MGI4533V/nNoGqEg+VXpM=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "update-dahlia-dependency";

```suggestion
      name = "update-dahlia-dependency.patch";
```
