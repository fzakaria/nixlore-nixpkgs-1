From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Whitesur-icon-theme
Date: Sun, 09 Feb 2025 13:50:41 +0000
Message-ID: <380279.c2646312531@nixpkgs.nixlore.dev>
In-Reply-To: <380279@nixpkgs.nixlore.dev>
References: <380279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380279#issuecomment-2646312531
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating the package but also found some dangling links:
```
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur-dark/actions/32/open-menu-symbolic.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur-dark/actions/32/open-menu.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/stock_new-template.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/text-x-preview.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/application-vnd.cups-pdf-banner.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/text-x-preview.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/text-x-preview.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/empty.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/gtk-file.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/empty.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/gnome-fs-regular.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/mimes/16/empty.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/apps/scalable/lutris_dota-2.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/apps/scalable/dota2.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/devices/scalable/device-notifier.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/devices/scalable/drive-removable-media-usb.svg
       > ERROR: noBrokenSymlinks: the symlink /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/actions/32/open-menu-symbolic.svg points to a missing target /nix/store/yiyi2y3gwcsarbjpc1mv27la5a45lvbw-Whitesur-icon-theme-2025-02-09/share/icons/WhiteSur/actions/32/open-menu.svg
       > ERROR: noBrokenSymlinks: found 9 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/n4ggqlh6dva82gxq9l38pdr8jcm00fq4-Whitesur-icon-theme-2025-02-09.drv'.
```
