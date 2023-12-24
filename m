From: "sinanmohd" <sinanmohd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: rename, init dendrite
Date: Sun, 24 Dec 2023 14:00:22 +0000
Message-ID: <276407.rc1435830573@nixpkgs.nixlore.dev>
In-Reply-To: <276407.rc1435811725@nixpkgs.nixlore.dev>
References: <276407@nixpkgs.nixlore.dev> <276407.rc1435811725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276407#discussion_r1435830573
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -59,6 +59,10 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
>    Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
>  
> +- `services.matrix-synapse.sliding-sync` is renamed to `services.matrix-sliding-sync`.
> +   neither the nixos module nor the sliding-sync implementation is synapse

[from sliding-sync git repo](https://github.com/matrix-org/sliding-sync#usage)
> The proxy works fine with Dendrite and Synapse, but it doesn't work well with Conduit due to spec violations in the state of a room in /sync

I'm running sliding sync with dendrite on my homeserver
