From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Systemd: cosmetic modifications
Date: Sun, 21 Jan 2024 14:19:14 +0000
Message-ID: <271085.rc1460910176@nixpkgs.nixlore.dev>
In-Reply-To: <271085.rc1460830522@nixpkgs.nixlore.dev>
References: <271085@nixpkgs.nixlore.dev> <271085.rc1460830522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271085#discussion_r1460910176
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -820,15 +820,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      sysvinit. Other parts include a logging daemon, utilities to control basic
> +      system configuration like the hostname, date, locale, maintain a list of
> +      logged-in users and running containers and virtual machines, system
> +      accounts, runtime directories and settings, and daemons to manage simple
> +      network configuration, network time synchronization, log forwarding, and
> +      name resolution.
> +    '';
> +    license = with lib.licenses; [ lgpl21Plus ];

Check https://github.com/systemd/systemd/blob/720c618397397f958caeb050a1528eb0d6f7a4a6/LICENSES/README.md?plain=1#L37, it explains the state of licensing.
