From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sat, 13 Jul 2024 19:57:26 +0000
Message-ID: <307068.rc1676929836@nixpkgs.nixlore.dev>
In-Reply-To: <307068.patch.2328731ad041@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.patch.2328731ad041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676929836
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -873,7 +773,8 @@ stdenv.mkDerivation (finalAttrs: {
>      interfaceVersion = 2;
>  
>      inherit withBootloader withCryptsetup withEfi withHostnamed withImportd withKmod
> -      withLocaled withMachined withPortabled withTimedated withUtmp util-linux kmod kbd;
> +      withLocaled withMachined withPortabled withTimedated withTpm2Tss withUtmp
> +      util-linux kmod kbd;

The styling from `nixfmt-rfc-style` is going to make this so much more readable.
