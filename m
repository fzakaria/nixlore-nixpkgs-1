From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Fri, 21 Mar 2025 23:44:00 +0000
Message-ID: <388902.rc2008483832@nixpkgs.nixlore.dev>
In-Reply-To: <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.patch.4bfed7f589a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2008483832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -555,6 +555,8 @@
>  
>  - `services.cloudflared` now uses a dynamic user, and its `user` and `group` options have been removed. If the user or group is still necessary, they can be created manually.
>  
> +- GNOME/GDM's X11 session can be disabled via the new [`services.xserver.displayManager.gdm.xorg`](#opt-services.xserver.displayManager.gdm.xorg) option.

It should be possible to use a shortcut:

```suggestion
- GNOME/GDM's X11 session can be disabled via the new [](#opt-services.xserver.displayManager.gdm.xorg) option.
```
