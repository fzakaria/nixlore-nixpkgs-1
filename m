From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 05:07:37 +0000
Message-ID: <341219.c2362834359@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362834359
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as sanity check this does work with XDG

```
fabian@nixos ~/D/O/n/main (main) [0|1]> set | rg "^XDG"
XDG_CONFIG_DIRS /etc/xdg:/home/fabian/.nix-profile/etc/xdg:/nix/profile/etc/…
XDG_CURRENT_DESKTOP GNOME
XDG_DATA_DIRS /nix/store/8appd5xkba82ci144pynb4f722khaqav-shared-mime-info…
XDG_MENU_PREFIX gnome-
XDG_RUNTIME_DIR /run/user/1000
XDG_SESSION_CLASS user
XDG_SESSION_DESKTOP gnome
XDG_SESSION_TYPE wayland
fabian@nixos ~/D/O/n/main (main)>
```
