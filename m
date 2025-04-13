From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ilmbase: fix meta.description
Date: Sun, 13 Apr 2025 01:00:19 +0000
Message-ID: <398224.rc2040844333@nixpkgs.nixlore.dev>
In-Reply-To: <398224.patch.b8e65b7ae3d4@nixpkgs.nixlore.dev>
References: <398224@nixpkgs.nixlore.dev> <398224.patch.b8e65b7ae3d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398224#discussion_r2040844333
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilmbase/package.nix b/pkgs/by-name/il/ilmbase/package.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation {
>    '';
>  
>    meta = with lib; {
> -    description = " A library for 2D/3D vectors and matrices and other mathematical objects, functions and data types for computer graphics";
> +    description = "A library for 2D/3D vectors and matrices and other mathematical objects, functions and data types for computer graphics";

```suggestion
    description = "Library for 2D/3D vectors and matrices and other mathematical objects, functions and data types for computer graphics";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
