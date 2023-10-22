From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sun, 22 Oct 2023 08:13:59 +0000
Message-ID: <262579.rc1367859693@nixpkgs.nixlore.dev>
In-Reply-To: <262579.patch.310e449b0420@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev> <262579.patch.310e449b0420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#discussion_r1367859693
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -243,10 +248,62 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            elf2dmp) ;;
> +            qemu-edid) ;;
> +            qemu-img) ;;
> +            qemu-io) ;;
> +            qemu-nbd) ;;
> +            qemu-pr-helper) ;;
> +            qemu-storage-daemon) ;;
> +            qemu-kvm)

qemu-kvm is not something the upstream build system generates.
