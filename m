From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itk: add myself as maintainer
Date: Wed, 21 Aug 2024 01:51:57 +0000
Message-ID: <336214.rc1724185546@nixpkgs.nixlore.dev>
In-Reply-To: <336214.patch.b4b818370c1f@nixpkgs.nixlore.dev>
References: <336214@nixpkgs.nixlore.dev> <336214.patch.b4b818370c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336214#discussion_r1724185546
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -79,7 +101,10 @@ stdenv.mkDerivation {
> [...]
>    ];
>  
> -  nativeBuildInputs = [ cmake xz ];
> +  nativeBuildInputs = [
> +    cmake
> +    xz
> +  ];
>    buildInputs = [

```suggestion
  ];

  buildInputs = [
```
