From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Sun, 29 Jun 2025 04:04:07 +0000
Message-ID: <420888.rc2173590240@nixpkgs.nixlore.dev>
In-Reply-To: <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev> <420888.patch.7dee852c0058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#discussion_r2173590240
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      - Device Trees (FDTs), with automatic selection based on the platform
> +      - Initramfs images (compressed CPIO archives)
> +      - Kernel images in Linux ARM64 boot format (optionally compressed)
> +      - Configuration statements
> +      - Chainloads another version of itself from a FAT32 partition (if configured to do so)
> +    '';
> +    homepage = "https://github.com/AsahiLinux/m1n1";
> +    changelog = "https://github.com/AsahiLinux/m1n1/releases/tag/v${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/AsahiLinux/m1n1/releases/tag/${finalAttrs.src.tag}";
```
