From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Tue, 27 Aug 2024 12:26:30 +0000
Message-ID: <335751.rc1732752719@nixpkgs.nixlore.dev>
In-Reply-To: <335751.patch.0539d522be2f@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.patch.0539d522be2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1732752719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -387,6 +387,11 @@
> 
>  - `restic` module now has an option for inhibiting system sleep while backups are running, defaulting to off (not inhibiting sleep), available as [`services.restic.backups.<name>.inhibitsSleep`](#opt-services.restic.backups._name_.inhibitsSleep).
> 
> +- `cargo-tauri.hook` was introduced to help users build
> +  [Tauri](https://tauri.app/) projects. It is meant to be used alongside
> +  `rustPlatform.buildRustPackage` and Node hooks such as `npmConfigHook`,
> +  `pnpm.configHook`, and the new `yarnConfig`

Restricting ourselves to just 80 characters makes this kinda hard to read.
