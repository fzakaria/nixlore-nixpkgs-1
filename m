From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.66.0 -> 1.67.0
Date: Sun, 03 Mar 2024 20:56:21 +0000
Message-ID: <293059.rc1510394001@nixpkgs.nixlore.dev>
In-Reply-To: <293059.patch.c11af415ddbd@nixpkgs.nixlore.dev>
References: <293059@nixpkgs.nixlore.dev> <293059.patch.c11af415ddbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293059#discussion_r1510394001
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -17,12 +17,12 @@ let
> [...]
> -  version = "1.66.0";
> +  version = "1.67.0";
>    src = fetchFromGitHub {
>      owner = "llvm";
>      repo = "circt";
>      rev = "firtool-${version}";
> -    sha256 = "sha256-7O2YUZq0GBS2xvsXg0v55XZXAzqsbHjeKNgqMbNRT8E=";
> +    sha256 = "sha256-ftKtqKIgGVqiETTsirhydjmFiozqHoMRdu+IBZc8iMI=";

```suggestion
    hash = "sha256-ftKtqKIgGVqiETTsirhydjmFiozqHoMRdu+IBZc8iMI=";
```
