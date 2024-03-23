From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sat, 23 Mar 2024 17:00:35 +0000
Message-ID: <297434.rc1536662228@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#discussion_r1536662228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -37,6 +37,11 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - A new option `virtualisation.containers.cdi` was added. It contains `static` and `dynamic` attributes (corresponding to `/etc/cdi` and `/run/cdi` respectively) to configure the Container Device Interface (CDI).
>  
> +- A new display-manager `services.xserver.displayManager.ly` was added. It is a
> +  tui based replacement of sddm and lightdm for window manager users. Users can
> +  use it by `services.xserver.displayManager.ly.enable` and config it by
> +  `services.xserver.displayManager.ly.settings` to generate `/etc/ly/config.ini`


```suggestion
- A new display-manager `services.xserver.displayManager.ly` was added.
  It is a tui based replacement of sddm and lightdm for window manager users.
  Users can use it by `services.xserver.displayManager.ly.enable` and config it by
  `services.xserver.displayManager.ly.settings` to generate `/etc/ly/config.ini`
```
One sentence per line is way easier to read.
