From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miraclecast: 1.0-20190403 -> 1.0-20231112
Date: Sat, 30 Dec 2023 05:30:35 +0000
Message-ID: <277656.rc1438474643@nixpkgs.nixlore.dev>
In-Reply-To: <277656.patch.05e97cbddd98@nixpkgs.nixlore.dev>
References: <277656@nixpkgs.nixlore.dev> <277656.patch.05e97cbddd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277656#discussion_r1438474643
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/miraclecast/default.nix b/pkgs/os-specific/linux/miraclecast/default.nix
> @@ -1,24 +1,25 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner  = "albfan";
>      repo   = "miraclecast";
> -    rev    = "960a785e10523cc525885380dd03aa2c5ba11bc7";
> -    sha256 = "05afqi33rv7k6pbkkw4mynj6p97vkzhhh13y5nh0yxkyhcgf45pm";
> +    rev    = "af6ab257eae83bb0270a776a8fe00c0148bc53c4";
> +    sha256 = "sha256-3ZIAvA3w/ZhoJtVmUD444nch0PGD58PdBRke7zd9IuQ=";

```suggestion
    hash = "sha256-3ZIAvA3w/ZhoJtVmUD444nch0PGD58PdBRke7zd9IuQ=";
```
Small code update
