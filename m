From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Linux Hardened Kernels 2024-05-03
Date: Fri, 17 May 2024 10:36:29 +0000
Message-ID: <308833.rc1604740893@nixpkgs.nixlore.dev>
In-Reply-To: <308833.rc1594774942@nixpkgs.nixlore.dev>
References: <308833@nixpkgs.nixlore.dev> <308833.rc1594774942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308833#discussion_r1604740893
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
> @@ -58,5 +58,15 @@
> [...]
> +        "patch": {
> +            "extra": "-hardened1",
> +            "name": "linux-hardened-6.8.9-hardened1.patch",
> +            "sha256": "115d1fgddfcffmfg5f31w50lf2cskkwakngb343didrwfa28nrxf",
> +            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.8.9-hardened1/linux-hardened-6.8.9-hardened1.patch"
> +        },
> +        "sha256": "1dn9bgmf03bdfbmgq98d043702g808rjikxs2i9yia57iqiz21gr",
> +        "version": "6.8.9"

Thanks for noting, I'd totally missed that part. Fixed in my latest diff :-)
