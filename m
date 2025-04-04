From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sh4d0wup: init at 0.11.0
Date: Fri, 04 Apr 2025 18:47:53 +0000
Message-ID: <395433.rc2029286580@nixpkgs.nixlore.dev>
In-Reply-To: <395433.patch.68f90f4481c4@nixpkgs.nixlore.dev>
References: <395433@nixpkgs.nixlore.dev> <395433.patch.68f90f4481c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395433#discussion_r2029286580
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  rustc,
> +  sequoia-sq,
> +  shared-mime-info,
> +  xz, # for liblzma
> +  zstd,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

you could use finalAttrs here, makes it easier to override
