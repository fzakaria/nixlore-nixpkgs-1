From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itk: add myself as maintainer
Date: Wed, 21 Aug 2024 01:52:12 +0000
Message-ID: <336214.rc1724185718@nixpkgs.nixlore.dev>
In-Reply-To: <336214.patch.b4b818370c1f@nixpkgs.nixlore.dev>
References: <336214@nixpkgs.nixlore.dev> <336214.patch.b4b818370c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336214#discussion_r1724185718
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -109,9 +134,8 @@ stdenv.mkDerivation {
>  
>    meta = {
>      description = "Insight Segmentation and Registration Toolkit";
> -    mainProgram = "itkTestDriver";
>      homepage = "https://www.itk.org";
>      license = lib.licenses.asl20;
> -    maintainers = [ ];
> +    maintainers = [ lib.maintainers.bcdarwin ];

This is slightly more welcoming for someone to add themself as a co-maintainer
```suggestion
    maintainers = with lib.maintainers; [ bcdarwin ];
```
