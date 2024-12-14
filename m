From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/xdg/*: disable by default
Date: Sat, 14 Dec 2024 06:34:48 +0000
Message-ID: <327703.rc1884852905@nixpkgs.nixlore.dev>
In-Reply-To: <327703.patch.93383f9386ce@nixpkgs.nixlore.dev>
References: <327703@nixpkgs.nixlore.dev> <327703.patch.93383f9386ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327703#discussion_r1884852905
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -267,6 +267,9 @@
> 
>  - `bluemap` has changed the format used to store map tiles, and the database layout has been heavily modified. Upstream recommends a clean reinstallation: <https://github.com/BlueMap-Minecraft/BlueMap/releases/tag/v5.2>. Unless you are using an SQL storage backend, this should only entail deleting the contents of `config.services.bluemap.coreSettings.data` (defaults to `/var/lib/bluemap`) and `config.services.bluemap.webRoot` (defaults to `/var/lib/bluemap/web`).
> 
> +- `xdg.autostart.enable`, `xdg.icons.enable`, `xdg.menues.enable`, `xdg.mime.enable` and `xdg.sounds.enable` default now to false but all desktop managers in nixpkgs itself activate them.
> +  If you roll your own desktop, you might need to enable them explicitly.
> +

This needs to be moved, as 24.11 already released.
