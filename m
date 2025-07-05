From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: fix static build
Date: Sat, 05 Jul 2025 07:10:02 +0000
Message-ID: <422618.rc2186900009@nixpkgs.nixlore.dev>
In-Reply-To: <422618.patch.bc884bc5f6a0@nixpkgs.nixlore.dev>
References: <422618@nixpkgs.nixlore.dev> <422618.patch.bc884bc5f6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422618#discussion_r2186900009
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
> @@ -28,6 +28,11 @@ stdenv.mkDerivation rec {
>        url = "https://raw.githubusercontent.com/void-linux/void-packages/6c1192cbf166698932030c2e3de71db1885a572d/srcpkgs/kexec-tools/patches/ppc64-elfv2.patch";
>        sha256 = "19wzfwb0azm932v0vhywv4221818qmlmvdfwpvvpfyw4hjsc2s1l";
>      })
> +    # Fix for static builds

Maybe note that this can be removed once the package is updated?
