From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: init stdenv.mkDerivation doc-comment
Date: Thu, 19 Sep 2024 14:52:19 +0000
Message-ID: <343031.rc1766984209@nixpkgs.nixlore.dev>
In-Reply-To: <343031.patch.f14a171413e0@nixpkgs.nixlore.dev>
References: <343031@nixpkgs.nixlore.dev> <343031.patch.f14a171413e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343031#discussion_r1766984209
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -42,6 +42,17 @@ let
>    inherit (import ../../build-support/lib/cmake.nix { inherit lib stdenv; }) makeCMakeFlags;
>    inherit (import ../../build-support/lib/meson.nix { inherit lib stdenv; }) makeMesonFlags;
>  
> +  /**
> +    This function returns a derivation.
> +
> +    Full reference see: https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv

```suggestion
    Reference documentation: https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv
```
