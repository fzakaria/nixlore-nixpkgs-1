From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: 3.07.1 -> 3.15.2
Date: Fri, 06 Dec 2024 10:34:58 +0000
Message-ID: <334459.rc1873013463@nixpkgs.nixlore.dev>
In-Reply-To: <334459@nixpkgs.nixlore.dev>
References: <334459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334459#discussion_r1873013463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
> @@ -1,32 +1,32 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "sdrplay";
>    inherit version;
>  
> -  src = fetchurl srcs."${arch}";
> +  src = fetchurl {
> +    url = "https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-${version}.run";
> +    sha256 = "sha256-OpfKdkJju+dvsPIiDmQIlCNX6IZMGeFAim1ph684L+M=";

```suggestion
    `hash = "sha256-OpfKdkJju+dvsPIiDmQIlCNX6IZMGeFAim1ph684L+M=";
```
