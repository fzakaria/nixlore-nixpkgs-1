From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Mon, 16 Dec 2024 04:19:54 +0000
Message-ID: <317335.rc1886144906@nixpkgs.nixlore.dev>
In-Reply-To: <317335.patch.19cbd92b85fe@nixpkgs.nixlore.dev>
References: <317335@nixpkgs.nixlore.dev> <317335.patch.19cbd92b85fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317335#discussion_r1886144906
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -43,6 +46,20 @@ stdenv.mkDerivation {
> [...]
>    };
>  
> +  preConfigure =
> +    let
> +      vtk-dicom = fetchFromGitHub {
> +        owner = "dgobbi";
> +        repo = "vtk-dicom";
> +        rev = "v0.8.17";

nit: you can now use `tag` for tags instead of `rev`.
