From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: use nixpkgs' gnu-efi
Date: Tue, 04 Jun 2024 22:58:47 +0000
Message-ID: <317169.rc1626726486@nixpkgs.nixlore.dev>
In-Reply-To: <317169.rc1626569596@nixpkgs.nixlore.dev>
References: <317169@nixpkgs.nixlore.dev> <317169.rc1626569596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317169#discussion_r1626726486
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -65,6 +67,8 @@ stdenv.mkDerivation {
>        "0018-prevent-pow-optimization.patch"
>        "26f0e7b2"
>        "sha256-dVzXBi/oSV9vYgU85mRFHBKuZdup+1x1BipJX74ED7E=")
> +    # Fixes build with "modern" gnu-efi
> +    ./import-efisetjmp.patch

opened #317314 (but let's not let that hold back this PR)
