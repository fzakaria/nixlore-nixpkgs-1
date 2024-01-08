From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/archisteamfarm: don't use asf abbreviation for more clarity
Date: Mon, 08 Jan 2024 20:23:02 +0000
Message-ID: <272147.rc1445287884@nixpkgs.nixlore.dev>
In-Reply-To: <272147.patch.2d324fc2426f@nixpkgs.nixlore.dev>
References: <272147@nixpkgs.nixlore.dev> <272147.patch.2d324fc2426f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272147#discussion_r1445287884
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -72,6 +72,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
>    Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
>  
> +- `services.archisteamfarm` no longer uses the abbreviation `asf` for its state direcotry (`/var/lib/asf`), user and group (both `asf`). Instead the long name `archisteamfarm` is used.

Should this mention that it only does this vor stateversions >= 24.05
