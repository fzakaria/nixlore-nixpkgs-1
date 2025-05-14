From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bwa: unstable-2022-09-23 -> 0.7.19 (r1273)
Date: Wed, 14 May 2025 23:20:09 +0000
Message-ID: <406980.rc2089895483@nixpkgs.nixlore.dev>
In-Reply-To: <406980.patch.d6c4a8a4e540@nixpkgs.nixlore.dev>
References: <406980@nixpkgs.nixlore.dev> <406980.patch.d6c4a8a4e540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406980#discussion_r2089895483
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bw/bwa/package.nix b/pkgs/by-name/bw/bwa/package.nix
> @@ -12,8 +12,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "lh3";
>      repo = "bwa";
> -    rev = "139f68fc4c3747813783a488aef2adc86626b01b";
> -    hash = "sha256-8u35lTK6gBKeapYoIkG9MuJ/pyy/HFA2OiPn+Ml2C6c=";
> +    rev = "b92993c1161e73167181558856567ef2f367e3f0";

```suggestion
    tag = "v${version}";
```

and `version = "0.7.19"` should be set above.
