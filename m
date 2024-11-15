From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tesseract: 5.3.4 -> 5.5.0
Date: Fri, 15 Nov 2024 14:14:49 +0000
Message-ID: <353902.rc1843889442@nixpkgs.nixlore.dev>
In-Reply-To: <353902.patch.efad6261977a@nixpkgs.nixlore.dev>
References: <353902@nixpkgs.nixlore.dev> <353902.patch.efad6261977a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353902#discussion_r1843889442
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
> @@ -21,26 +36,29 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  passthru.updateScript = nix-update-script { };
>    meta = {
>      description = "OCR engine";
>      homepage = "https://github.com/tesseract-ocr/tesseract";
>      license = lib.licenses.asl20;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ patrickdag ];

Can you make this a separate commit, too.
