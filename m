From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Sat, 09 Aug 2025 16:33:58 +0000
Message-ID: <405600.rc2264847866@nixpkgs.nixlore.dev>
In-Reply-To: <405600.rc2264833795@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev> <405600.rc2264833795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#discussion_r2264847866
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -0,0 +1,136 @@
> [...]
> +			if [ -z "$remote" ]; then
> +				remote="$1"
> +				shift
> +			elif [ -z "$state" ]; then
> +				state="$1"
> +				shift
> +			elif [ -z "$exp_hash" ]; then
> +				hash="$1"

Oh, I read this wrong. I see the error.
