From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stirling-pdf: init module
Date: Mon, 05 Aug 2024 00:16:08 +0000
Message-ID: <330046.rc1703425085@nixpkgs.nixlore.dev>
In-Reply-To: <330046.rc1703151912@nixpkgs.nixlore.dev>
References: <330046@nixpkgs.nixlore.dev> <330046.rc1703151912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330046#discussion_r1703425085
X-GitHub-Login: DCsunset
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

That's a good point. I'll work on a PR later for the stirling-pdf pkg itself
