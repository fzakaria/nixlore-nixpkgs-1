From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Sun, 16 Mar 2025 13:21:30 +0000
Message-ID: <389848.rc1997611094@nixpkgs.nixlore.dev>
In-Reply-To: <389848.rc1997562531@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev> <389848.rc1997562531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#discussion_r1997611094
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  openssl,
> +  pkg-config,
> +  rust-jemalloc-sys,
> +  rustPlatform,
> +  stdenv,

Ok understood. `nix-init` would need to be updated indeed.
The "apparition ordering" is way more common across the `nixpkgs` code base. This is why I asked you to adopt it.
