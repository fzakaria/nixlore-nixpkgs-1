From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Mon, 16 Dec 2024 15:06:46 +0000
Message-ID: <362278.rc1886980253@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1886952521@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1886952521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1886980253
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -146,6 +146,12 @@
>  
>  - `networking.wireguard` now has an optional networkd backend. It is enabled by default when `networking.useNetworkd` is enabled, and it can be enabled alongside scripted networking with `networking.wireguard.useNetworkd`. Some `networking.wireguard` options have slightly different behavior with the networkd and script-based backends, documented in each option.
>  
> +- `buildDotnetModule` now uses JSON-based instead of nix-based lockfiles.
> +  Support for nix-based lockfiles was kept for compatibility, however this support will be dropped in the future.

Deprecated can be a shorter word for it, however I prefer making it explicit we don't have plans to keep it around, considering the amount of things in the tech world that are _technically_ deprecated but stay around for ages.
