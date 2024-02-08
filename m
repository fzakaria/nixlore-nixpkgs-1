From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysolfc: 2.20.1 -> 2.21.0
Date: Thu, 08 Feb 2024 07:00:22 +0000
Message-ID: <287161.rc1482485471@nixpkgs.nixlore.dev>
In-Reply-To: <287161.patch.ea67eb20789f@nixpkgs.nixlore.dev>
References: <287161@nixpkgs.nixlore.dev> <287161.patch.ea67eb20789f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287161#discussion_r1482485471
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pysolfc/default.nix b/pkgs/games/pysolfc/default.nix
> @@ -7,21 +7,21 @@
> [...]
> -  version = "2.20.1";
> +  pname = "pysolfc";
> +  version = "2.21.0";
>  
>    src = fetchzip {
> -    url = "https://versaweb.dl.sourceforge.net/project/pysolfc/PySolFC/PySolFC-${version}/PySolFC-${version}.tar.xz";
> -    hash = "sha256-mEnsq8Su0ses+nqoSFC+Wr0MHY7aTDMbtDV8toYVNPY=";
> +    url = "mirror://sourceforge/${pname}/PySolFC-${version}.tar.xz";

```suggestion
    url = "mirror://sourceforge/pysolfc/PySolFC-${version}.tar.xz";
```
