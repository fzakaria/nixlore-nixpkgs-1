From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysolfc: 2.20.1 -> 2.21.0
Date: Thu, 08 Feb 2024 07:00:33 +0000
Message-ID: <287161.rc1482485595@nixpkgs.nixlore.dev>
In-Reply-To: <287161.patch.ea67eb20789f@nixpkgs.nixlore.dev>
References: <287161@nixpkgs.nixlore.dev> <287161.patch.ea67eb20789f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287161#discussion_r1482485595
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
> @@ -7,21 +7,21 @@
> [...]
> -    hash = "sha256-mEnsq8Su0ses+nqoSFC+Wr0MHY7aTDMbtDV8toYVNPY=";
> +    url = "mirror://sourceforge/${pname}/PySolFC-${version}.tar.xz";
> +    hash = "sha256-Deye7KML5G6RZkth2veVgPOWZI8gnusEvszlrPTAhag=";
>    };
>  
>    cardsets = fetchzip {
> -    url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySolFC-Cardsets/PySolFC-Cardsets-2.2/PySolFC-Cardsets-2.2.tar.bz2";
> +    url = "mirror://sourceforge/${pname}/PySolFC-Cardsets-2.2.tar.bz2";

```suggestion
    url = "mirror://sourceforge/pysolfc/PySolFC-Cardsets-2.2.tar.bz2";
```
