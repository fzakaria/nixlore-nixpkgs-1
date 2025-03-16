From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnu-efi: 3.0.18 -> 4.0.0, adopt, modernise; gnu-efi_3: init at 3.0.19
Date: Sun, 16 Mar 2025 10:55:10 +0000
Message-ID: <388761.rc1997558576@nixpkgs.nixlore.dev>
In-Reply-To: <388761.patch.4d057a792466@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev> <388761.patch.4d057a792466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761#discussion_r1997558576
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnu-efi_3/package.nix b/pkgs/by-name/gn/gnu-efi_3/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  fetchFromGitHub,
> +  pciutils,
> +  refind,
> +}:
> +
> +assert lib.assertMsg stdenv.hostPlatform.isEfi "gnu-efi may only be built for EFI platforms";
> +
> +stdenv.mkDerivation rec {

finalAttrs
