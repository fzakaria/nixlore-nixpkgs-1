From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: disable tesseract support
Date: Thu, 16 Jan 2025 20:32:34 +0000
Message-ID: <369368.rc1919162694@nixpkgs.nixlore.dev>
In-Reply-To: <369368.patch.3ecfcd5d988a@nixpkgs.nixlore.dev>
References: <369368@nixpkgs.nixlore.dev> <369368.patch.3ecfcd5d988a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369368#discussion_r1919162694
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
> @@ -20,12 +20,16 @@
>    mupdf,
>    enableDJVU ? true,
>    djvulibre,
> -  enableGOCR ? false,
> -  gocr, # Disabled by default due to crashes
> -  enableTesseract ? true,
> -  leptonica,
> +  enableGOCR ? false, # Disabled by default due to crashes

Thanks, I get that comment now.
