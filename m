From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uart: init at 0.1.1
Date: Sun, 30 Mar 2025 15:31:30 +0000
Message-ID: <394579.rc2020184970@nixpkgs.nixlore.dev>
In-Reply-To: <394579.patch.aac0d53f8d36@nixpkgs.nixlore.dev>
References: <394579@nixpkgs.nixlore.dev> <394579.patch.aac0d53f8d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394579#discussion_r2020184970
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtk_uart/package.nix b/pkgs/by-name/mt/mtk_uart/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  libusb1,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

You can use `(finalAttrs:` on `buildRustPackage`
