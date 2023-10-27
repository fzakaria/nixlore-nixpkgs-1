From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Fri, 27 Oct 2023 15:14:38 +0000
Message-ID: <261138.rc1374721340@nixpkgs.nixlore.dev>
In-Reply-To: <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.patch.7a40fdc288e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1374721340
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/kseexpr/package.nix b/pkgs/by-name/ks/kseexpr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +, fetchFromGitLab
> +, sd
> +, cmake
> +, qt5
> +, libsForQt5
> +, bison, flex, llvm, extra-cmake-modules
> +}:
> +

```suggestion
{ lib
, stdenv
, fetchFromGitLab
, cmake
, extra-cmake-modules
, qt5
, libsForQt5
, bison
, flex
, llvm
}:
```
