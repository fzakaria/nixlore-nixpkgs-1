From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syslinux: Use Nixpkgs' gnu-efi
Date: Mon, 03 Jun 2024 21:42:11 +0000
Message-ID: <317030.rc1625082056@nixpkgs.nixlore.dev>
In-Reply-To: <317030.patch.d38bc8b64c1a@nixpkgs.nixlore.dev>
References: <317030@nixpkgs.nixlore.dev> <317030.patch.d38bc8b64c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317030#discussion_r1625082056
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -111,8 +115,22 @@ stdenv.mkDerivation {
>      "MANDIR=$(out)/share/man"
>      "PERL=perl"
>      "HEXDATE=0x00000000"
> +    # Works around confusing (unrelated) error messages when upx is not made availab.e

```suggestion
    # Works around confusing (unrelated) error messages when upx is not made available
```
