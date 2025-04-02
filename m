From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Wed, 02 Apr 2025 08:29:58 +0000
Message-ID: <393724.rc2024336908@nixpkgs.nixlore.dev>
In-Reply-To: <393724.patch.d895f1b957b6@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev> <393724.patch.d895f1b957b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#discussion_r2024336908
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -33,8 +38,19 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/jemalloc/jemalloc/commit/4422f88d17404944a312825a1aec96cd9dc6c165.patch";
>        hash = "sha256-dunkE7XHzltn5bOb/rSHqzpRniAFuGubBStJeCxh0xo=";
>      })
> +    ./o3-to-o2.patch

Perhaps adding a comment for the next maintainers indicating if this patch should be removed in future release or smth like that?
