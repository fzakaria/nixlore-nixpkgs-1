From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Sat, 03 Feb 2024 00:15:33 +0000
Message-ID: <278050.rc1476888756@nixpkgs.nixlore.dev>
In-Reply-To: <278050.patch.a907d05c506f@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev> <278050.patch.a907d05c506f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#discussion_r1476888756
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -130,6 +130,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - The option [`services.nextcloud.config.dbport`] of the Nextcloud module was removed to match upstream.
>    The port can be specified in [`services.nextcloud.config.dbhost`](#opt-services.nextcloud.config.dbhost).
>  
> +- With a bump to `sonarr` v4, existing config database files will be upgraded automatically, but the [upstream release announcement](https://forums.sonarr.tv/t/sonarr-v4-released/33089) reports that such upgrades have failed in the past when existing working configs were actually corrupted.

How is this actionable to the user?
