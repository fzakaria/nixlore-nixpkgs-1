From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli: init at 1.0.4
Date: Mon, 03 Feb 2025 07:14:35 +0000
Message-ID: <378111.rc1938888648@nixpkgs.nixlore.dev>
In-Reply-To: <378111.patch.9ab93e1f7909@nixpkgs.nixlore.dev>
References: <378111@nixpkgs.nixlore.dev> <378111.patch.9ab93e1f7909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378111#discussion_r1938888648
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  rustPlatform,
> +  dbus,
> +  xorg,
> +  pkg-config,
> +  writableTmpDirAsHomeHook,
> +  nix-update-script,
> +  llvmPackages,
> +  stdenv,

`stdenv` should go at the top, right after `lib`.
