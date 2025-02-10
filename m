From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Whitesur-icon-theme
Date: Mon, 10 Feb 2025 15:08:29 +0000
Message-ID: <380279.c2648309728@nixpkgs.nixlore.dev>
In-Reply-To: <380279@nixpkgs.nixlore.dev>
References: <380279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380279#issuecomment-2648309728
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently whitesur-icon-theme still has dangling symlinks. Wonder what is the better approach here, maybe I should contribute to the package and see if we can get it somewhere. (faster) I assume you don't use nix vince, right?

New:
```
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur-dark/actions/32/open-menu-symbolic.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur-dark/actions/32/open-menu.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/stock_new-template.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/text-x-preview.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/application-vnd.cups-pdf-banner.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/text-x-preview.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/text-x-preview.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/empty.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/gtk-file.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/empty.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/gnome-fs-regular.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/mimes/16/empty.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/apps/scalable/lutris_dota-2.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/apps/scalable/dota2.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/devices/scalable/device-notifier.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/devices/scalable/drive-removable-media-usb.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/actions/32/open-menu-symbolic.svg points to a missing target /nix/store/q54r5n363m6s6330k2mffp6amc5yd68c-Whitesur-icon-theme-2025-02-10/share/icons/WhiteSur/actions/32/open-menu.svg
ERROR: noBrokenSymlinks: found 9 dangling symlinks and 0 reflexive symlinks
