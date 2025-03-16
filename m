From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Sun, 16 Mar 2025 11:16:00 +0000
Message-ID: <389848.rc1997562498@nixpkgs.nixlore.dev>
In-Reply-To: <389848.patch.86e400b0d2b9@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev> <389848.patch.86e400b0d2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#discussion_r1997562498
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  openssl,
> +  pkg-config,
> +  rust-jemalloc-sys,
> +  rustPlatform,
> +  stdenv,
> +  sqlite,
> +  versionCheckHook,
> +  zstd,

Please, sort the inputs in the order of apparition in the derivation (except `lib` which should remain at the top).
