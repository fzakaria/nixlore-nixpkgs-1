From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: add `fallbackThemes` option
Date: Sun, 29 Sep 2024 10:54:35 +0000
Message-ID: <345057.rc1780014544@nixpkgs.nixlore.dev>
In-Reply-To: <345057.rc1779451852@nixpkgs.nixlore.dev>
References: <345057@nixpkgs.nixlore.dev> <345057.rc1779451852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345057#discussion_r1780014544
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -245,6 +245,7 @@ in {
>      systemd.services."drkonqi-coredump-processor@".wantedBy = ["systemd-coredump@.service"];
>  
>      xdg.icons.enable = true;
> +    xdg.icons.fallbackThemes = ["breeze" "Breeze_Light"];

What package are these defined `breeze_cursors`? In `kdePackages.breeze-icons`, I only see `breeze` and `breeze-dark` directories.
