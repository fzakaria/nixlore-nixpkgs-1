From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Thu, 12 Dec 2024 05:02:35 +0000
Message-ID: <362278.rc1881385723@nixpkgs.nixlore.dev>
In-Reply-To: <362278.r2497612613@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.r2497612613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1881385723
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -127,6 +127,10 @@
>  
>  - `networking.wireguard` now has an optional networkd backend. It is enabled by default when `networking.useNetworkd` is enabled, and it can be enabled alongside scripted networking with `networking.wireguard.useNetworkd`. Some `networking.wireguard` options have slightly different behavior with the networkd and script-based backends, documented in each option.
>  
> +- `buildDotnetModule` now uses JSON-based lockfiles instead of nix. Nix-based lockfiles were kept for compatibility however they should be migrated to JSON.

Some ideas for alternative wording:

```suggestion
- `buildDotnetModule` now uses JSON-based instead of nix-based lockfiles.
  - Support for nix-based lockfiles was kept for compatibility, however this support will be dropped in the future.
```
