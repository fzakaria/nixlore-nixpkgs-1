From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Wed, 19 Mar 2025 15:17:41 +0000
Message-ID: <388902.rc2003608714@nixpkgs.nixlore.dev>
In-Reply-To: <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2003608714
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -555,6 +555,8 @@
>  
>  - `services.cloudflared` now uses a dynamic user, and its `user` and `group` options have been removed. If the user or group is still necessary, they can be created manually.
>  
> +- GNOME's X11 session can be removed via the new [`waylandSessionOnly`](#opt-services.xserver.desktopManager.gnome.waylandSessionOnly) option.

Should this use the full option path?

```suggestion
- GNOME's X11 session can be removed via the new [`services.xserver.desktopManager.gnome.waylandSessionOnly`](#opt-services.xserver.desktopManager.gnome.waylandSessionOnly) option.
```
