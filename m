From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.8.6 -> 0.9.0
Date: Fri, 10 Jan 2025 03:55:01 +0000
Message-ID: <372389.rc1909778961@nixpkgs.nixlore.dev>
In-Reply-To: <372389.patch.8711bcf71aae@nixpkgs.nixlore.dev>
References: <372389@nixpkgs.nixlore.dev> <372389.patch.8711bcf71aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372389#discussion_r1909778961
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -145,7 +145,7 @@ def main() -> None:
>              tic = time.time()
>              driver.run_tests()
>              toc = time.time()
> -            logger.info(f"test script finished in {(toc-tic):.2f}s")
> +            logger.info(f"test script finished in {(toc - tic):.2f}s")

This too?
