From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Thu, 04 Sep 2025 00:27:13 +0000
Message-ID: <417062.rc2320523901@nixpkgs.nixlore.dev>
In-Reply-To: <417062.rc2320331874@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.rc2320331874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2320523901
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  buildPackages,
> +  meson,
> +  ninja,
> +  vulkan-headers,
> +  withGpu ? true,
> +}:
> +let
> +  virglrenderer = stdenv.mkDerivation (finalAttrs: {

My understanding (maybe incomplete) is that using it in-tree introduces hard to untangle inter-dependencies without original derivation maintainers' consent.
