From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Temporarily bring back multi-user -> network-online
Date: Thu, 25 Jan 2024 20:51:18 +0000
Message-ID: <283818.rc1466947913@nixpkgs.nixlore.dev>
In-Reply-To: <283818.rc1466946088@nixpkgs.nixlore.dev>
References: <283818@nixpkgs.nixlore.dev> <283818.rc1466946088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283818#discussion_r1466947913
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -138,13 +138,6 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
>    Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
>  
> -- `multi-user.target` no longer depends on `network-online.target`.

@RaitoBezarius the warning remains but the dependency is back. I figured we could put this back in the release notes when we remove the dependency again. But I can leave the bit about the warning in if you want.
