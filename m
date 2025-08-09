From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-pijul: init
Date: Sat, 09 Aug 2025 16:39:05 +0000
Message-ID: <405600.rc2264849370@nixpkgs.nixlore.dev>
In-Reply-To: <405600.rc2264837206@nixpkgs.nixlore.dev>
References: <405600@nixpkgs.nixlore.dev> <405600.rc2264837206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405600#discussion_r2264849370
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/nix-prefetch-pijul b/pkgs/build-support/fetchpijul/nix-prefetch-pijul
> @@ -0,0 +1,136 @@
> [...]
> +
> +name="fetchpijul"
> +remote=""
> +channel="main"
> +change=""
> +state=""
> +exp_hash=""
> +hash=""

That is a good idea which helps the `exp_hash` vs. `hash` error
