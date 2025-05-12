From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add release about for AmneziaWG support
Date: Mon, 12 May 2025 07:34:55 +0000
Message-ID: <406378.rc2084018039@nixpkgs.nixlore.dev>
In-Reply-To: <406378.patch.5a316930c8c1@nixpkgs.nixlore.dev>
References: <406378@nixpkgs.nixlore.dev> <406378.patch.5a316930c8c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406378#discussion_r2084018039
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -527,6 +529,8 @@
> 
>  - `networking.wireguard` now has an optional networkd backend. It is enabled by default when `networking.useNetworkd` is enabled, and it can be enabled alongside scripted networking with `networking.wireguard.useNetworkd`. Some `networking.wireguard` options have slightly different behavior with the networkd and script-based backends, documented in each option.
> 
> +- `networking.wireguard` adds support for the [AmneziaWG](https://amnezia.org/en) variant of the protocol. The variant to be used is set per interface as `networking.wireguard.interfaces.<name>.type`, defaulting to wireguard.

There's also the new module `programs.amnezia-vpn` introduced in this release. Can @averyanalex or @sund3RRR outline the differences of these approaches of using and Amnezia VPN? I'd like to to make this more clear in the release notes.
