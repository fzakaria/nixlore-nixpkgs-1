From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Mon, 30 Jun 2025 15:13:29 +0000
Message-ID: <421233.rc2175322611@nixpkgs.nixlore.dev>
In-Reply-To: <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2175322611
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
> @@ -0,0 +1,110 @@
> [...]
> +from test_driver.errors import MachineError
> +
> +
> +def perform_ocr_on_screenshot(screenshot_path: str) -> str:
> +    return perform_ocr_variants_on_screenshot(screenshot_path, False)[0]
> +
> +
> +def perform_ocr_variants_on_screenshot(

Ideally, all functions in this file would have docstrings.
