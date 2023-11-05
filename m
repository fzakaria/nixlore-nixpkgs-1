From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable the NIST SP800-90A DRBG
Date: Sun, 05 Nov 2023 16:08:58 +0000
Message-ID: <265388.rc1382602675@nixpkgs.nixlore.dev>
In-Reply-To: <265388.rc1382585559@nixpkgs.nixlore.dev>
References: <265388@nixpkgs.nixlore.dev> <265388.rc1382585559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265388#discussion_r1382602675
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -562,6 +562,12 @@ let
>        KEYS_REQUEST_CACHE               = whenAtLeast "5.3" yes;
>        # randomized slab caches
>        RANDOM_KMALLOC_CACHES            = whenAtLeast "6.6" yes;
> +
> +      # NIST SP800-90A DRBG modes - enabled by most distributions, required by some kernel modules (ShuffleCake)

Now it doesn't mention Shufflecake at all — was that intentional?
