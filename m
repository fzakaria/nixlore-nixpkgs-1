From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-isearch: unstable-2022-03-24 -> 2.20220925.4.0a-unstable-2025-03-16
Date: Fri, 18 Apr 2025 15:30:53 +0000
Message-ID: <393952.rc2050775579@nixpkgs.nixlore.dev>
In-Reply-To: <393952.rc2046413894@nixpkgs.nixlore.dev>
References: <393952@nixpkgs.nixlore.dev> <393952.rc2046413894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393952#discussion_r2050775579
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

Yep, opened the issue!
Hope this is what i was intended to do! :)
