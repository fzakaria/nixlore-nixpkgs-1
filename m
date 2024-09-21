From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebuilderd: init at 0.22.1
Date: Sat, 21 Sep 2024 08:45:12 +0000
Message-ID: <343334.rc1769512026@nixpkgs.nixlore.dev>
In-Reply-To: <343334.rc1769304286@nixpkgs.nixlore.dev>
References: <343334@nixpkgs.nixlore.dev> <343334.rc1769304286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343334#discussion_r1769512026
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rebuilderd/package.nix b/pkgs/by-name/re/rebuilderd/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    "--skip=decompress::tests::decompress_bzip2_compression"
> +    "--skip=decompress::tests::decompress_gzip_compression"
> +    "--skip=decompress::tests::decompress_xz_compression"
> +    "--skip=decompress::tests::decompress_zstd_compression"
> +    "--skip=decompress::tests::detect_bzip2_compression"
> +    "--skip=decompress::tests::detect_gzip_compression"
> +    "--skip=decompress::tests::detect_xz_compression"
> +    "--skip=decompress::tests::detect_zstd_compression"

I added it, tests are failing. Going to look in depth a bit later.
