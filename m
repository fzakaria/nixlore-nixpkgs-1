From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: pin uid/gid of jellyfin to 330
Date: Sat, 23 Mar 2024 13:58:38 +0000
Message-ID: <292327.rc1536637745@nixpkgs.nixlore.dev>
In-Reply-To: <292327.patch.aef1859e0965@nixpkgs.nixlore.dev>
References: <292327@nixpkgs.nixlore.dev> <292327.patch.aef1859e0965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292327#discussion_r1536637745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -253,6 +253,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
>    Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
>  
> +- `services.jellyfin` now has jellyfin user gid/uid pinned to 330. It's necessary to manually re-apply permission for files used by jellyfin. ([#292327](https://github.com/NixOS/nixpkgs/pull/292327))

We should put all text in the release notes especially when the linked PR does not contain a lengthy explanation.
