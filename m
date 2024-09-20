From: "kpcyrd" <kpcyrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebuilderd: init at 0.22.1
Date: Fri, 20 Sep 2024 22:02:43 +0000
Message-ID: <343334.rc1769304286@nixpkgs.nixlore.dev>
In-Reply-To: <343334.patch.2c8bdd00fdf8@nixpkgs.nixlore.dev>
References: <343334@nixpkgs.nixlore.dev> <343334.patch.2c8bdd00fdf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343334#discussion_r1769304286
X-GitHub-Login: kpcyrd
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

There's likely a runtime dependency missing on `shared-mime-info` (or Nix' equivalent)
