From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clevis: fix luks support
Date: Sun, 16 Feb 2025 20:56:59 +0000
Message-ID: <382585.rc1957412888@nixpkgs.nixlore.dev>
In-Reply-To: <382585.patch.b01a78c74ae9@nixpkgs.nixlore.dev>
References: <382585@nixpkgs.nixlore.dev> <382585.patch.b01a78c74ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382585#discussion_r1957412888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
> @@ -82,6 +82,9 @@ in
>          copy_bin_and_libs ${pkgs.jose}/bin/jose
>          copy_bin_and_libs ${pkgs.curl}/bin/curl
>          copy_bin_and_libs ${pkgs.bash}/bin/bash
> +        copy_bin_and_libs ${pkgs.cryptsetup}/bin/cryptsetup
> +        copy_bin_and_libs ${pkgs.gnused}/bin/gnused
> +        copy_bin_and_libs ${pkgs.gnugrep}/bin/gnugrep

I would recommend to sort those and the ones below
