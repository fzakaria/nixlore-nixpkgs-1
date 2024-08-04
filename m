From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: init module
Date: Sun, 04 Aug 2024 11:03:45 +0000
Message-ID: <330046.rc1703151912@nixpkgs.nixlore.dev>
In-Reply-To: <330046.patch.05113f61f031@nixpkgs.nixlore.dev>
References: <330046@nixpkgs.nixlore.dev> <330046.patch.05113f61f031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330046#discussion_r1703151912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -0,0 +1,110 @@
> [...]
> +        poppler_utils
> +        unoconv
> +        opencv
> +        pngquant
> +        tesseract
> +        python3Packages.weasyprint
> +        calibre
> +      ];

Why don't we patch the source instead by e.g. hardcoding the path to ocrmypdf in https://github.com/Stirling-Tools/Stirling-PDF/blob/d00e7fe958ac4c8fe315fa4891b7a46d16dbb8c9/src/main/java/stirling/software/SPDF/controller/api/converters/ConvertPDFToPDFA.java#L92?
