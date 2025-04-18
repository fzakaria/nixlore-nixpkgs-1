From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Fri, 18 Apr 2025 09:10:08 +0000
Message-ID: <393952.rc2050390976@nixpkgs.nixlore.dev>
In-Reply-To: <393952.rc2046413894@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.rc2046413894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2050390976
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
> @@ -7,17 +7,19 @@
> [...]
>      repo = "re-Isearch";
> -    rev = "e5953ea6c84285283be3689df7065908369cdbaf";
> -    sha256 = "sha256-D0PDqlWzIOHqdS2MlNzR2T5cyhiLcFlf30v6eFokoRQ=";
> +    rev = "56e0dfbe7468881b3958ca8e630f41a5354e9873";
> +    sha256 = "sha256-tI75D02/sFEkHDQX/BpDlu24WNP6Qh9G0MIfEvs8npM=";
>    };
>  
> +  patches = [ ./0001-fix-JsonHitTable-undefined-reference.patch ];

Hi,
Sorry if i misunderstood,
I checked in re-isearch git, and i couldnt find any PR fixing it nor any bug report about it..
I checked in nixpkgs, Incase i misunderstood here and i couldnt find any issues on re-isearch about it.

Could you clarify it for me?
I added the `# No upstream PR or issue exists for build error as of 2025-04-18` as of now
