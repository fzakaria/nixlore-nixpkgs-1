From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tonelib-noisereducer: 1.2.0 -> 2.0
Date: Mon, 09 Dec 2024 16:55:43 +0000
Message-ID: <360200.rc1876345936@nixpkgs.nixlore.dev>
In-Reply-To: <360200.patch.40d0e04cd062@nixpkgs.nixlore.dev>
References: <360200@nixpkgs.nixlore.dev> <360200.patch.40d0e04cd062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360200#discussion_r1876345936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonelib-noisereducer/package.nix b/pkgs/by-name/to/tonelib-noisereducer/package.nix
> @@ -1,30 +1,33 @@
> [...]
>    pname = "tonelib-noisereducer";
> -  version = "1.2.0";
> +  version = "2.0";
>  
>    src = fetchurl {
> -    url = "https://tonelib.net/download/221222/ToneLib-NoiseReducer-amd64.deb";
> -    sha256 = "sha256-27JuFVmamIUUKRrpjlsE0E6x+5X9RutNGPiDf5dxitI=";
> +    url = "https://web.archive.org/web/20241205221727/https://tonelib.vip/download/24-12-01/ToneLib-NoiseReducer-amd64.debhttps://tonelib.vip/download/24-12-01/ToneLib-NoiseReducer-amd64.deb";

```suggestion
    url = "https://web.archive.org/web/20241205221727/https://tonelib.vip/download/24-12-01/ToneLib-NoiseReducer-amd64.deb";
```
