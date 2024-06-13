From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 13:59:40 +0000
Message-ID: <319053.rc1638273211@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1638080869@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1638080869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1638273211
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  postBuild = ''
> +    mv rapidocr_onnxruntime rapidocr_onnxruntime_t
> +    mv rapidocr_onnxruntime_t/* .
> +  '';
> +
> +  meta = {
> +    description = "Cross platform OCR Library based on OnnxRuntime";
> +    homepage = "https://github.com/RapidAI/RapidOCR";

Fixed.
