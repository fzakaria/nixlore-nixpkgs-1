From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd-boot: Add support for the default option of loader.conf
Date: Fri, 04 Oct 2024 00:58:50 +0000
Message-ID: <346276.rc1786980989@nixpkgs.nixlore.dev>
In-Reply-To: <346276.patch.0fb4a408b02c@nixpkgs.nixlore.dev>
References: <346276@nixpkgs.nixlore.dev> <346276.patch.0fb4a408b02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346276#discussion_r1786980989
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -351,6 +353,21 @@ in {
> [...]
> +        Default boot entry. Sets the "default" configuration option
> +        of the loader.conf file.
> +
> +        If not set, the latest Nix generation will be used as the default entry.
> +
> +        See <https://www.freedesktop.org/software/systemd/man/latest/loader.conf.html#Options>.
> +      '';
> +    };

This option is outside of the scope of `options.boot.loader...`.
