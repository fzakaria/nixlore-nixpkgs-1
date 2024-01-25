From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Temporarily bring back multi-user -> network-online
Date: Thu, 25 Jan 2024 20:49:35 +0000
Message-ID: <283818.rc1466946088@nixpkgs.nixlore.dev>
In-Reply-To: <283818.patch.0d85bf0efed4@nixpkgs.nixlore.dev>
References: <283818@nixpkgs.nixlore.dev> <283818.patch.0d85bf0efed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283818#discussion_r1466946088
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -138,13 +138,6 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
>    Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
>  
> -- `multi-user.target` no longer depends on `network-online.target`.

This was only partially reverted, no?
