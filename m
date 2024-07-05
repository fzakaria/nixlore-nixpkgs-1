From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5779 -> 1.7.5919
Date: Fri, 05 Jul 2024 03:16:05 +0000
Message-ID: <324113.rc1666188100@nixpkgs.nixlore.dev>
In-Reply-To: <324113.patch.7da8f10decfc@nixpkgs.nixlore.dev>
References: <324113@nixpkgs.nixlore.dev> <324113.patch.7da8f10decfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324113#discussion_r1666188100
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/linux.nix b/pkgs/by-name/pc/pcsx2/linux.nix
> @@ -38,8 +37,8 @@ let
>    pcsx2_patches = fetchFromGitHub {
>      owner = "PCSX2";
>      repo = "pcsx2_patches";
> -    rev = "b3a788e16ea12efac006cbbe1ece45b6b9b34326";
> -    sha256 = "sha256-Uvpz2Gpj533Sr6wLruubZxssoXefQDey8GHIDKWhW3s=";
> +    rev = "9e71956797332471010e563a4b75a5934bef9d4e";
> +    sha256 = "sha256-jpaRpvJox78zRGyrVIGYVoSEo/ICBlBfw3dTMz9QGuU=";

```suggestion
    hash = "sha256-jpaRpvJox78zRGyrVIGYVoSEo/ICBlBfw3dTMz9QGuU=";
```
