From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sun, 10 May 2026 08:35:48 +0000
Message-ID: <371556.c4414851142@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4414851142
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @NeverBehave I just gave it a quick try, without using the module.

Server starts and creates files. Client starts but shows a white page.
https://github.com/user-attachments/assets/13004b5d-34da-4014-96e3-77de03b03a28
```bash
$ sudo ./result/bin/wifiman-desktopd
^C

$ ./result/bin/wifiman-desktop
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2572x1452 at position (0, 0)

(wifiman-desktop:36120): Gtk-CRITICAL **: 10:27:24.564: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(wifiman-desktop:36120): Gtk-CRITICAL **: 10:27:24.564: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(wifiman-desktop:36120): Gtk-CRITICAL **: 10:27:24.818: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(wifiman-desktop:36120): Gtk-CRITICAL **: 10:27:30.027: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
^C

$ tre /var/lib/wifiman/
/var/lib/wifiman/
├── wireguard-go -> /nix/store/9s9ji60sf4skgmqj1qn7hbldygxf8nyl-wifiman-1.2.8/lib/wifiman-desktop/wireguard-go
├── wg_report.sh -> /nix/store/9s9ji60sf4skgmqj1qn7hbldygxf8nyl-wifiman-1.2.8/lib/wifiman-desktop/wg_report.sh
├── wifiman-desktopd
├── service.json
├── wg-quick -> /nix/store/9s9ji60sf4skgmqj1qn7hbldygxf8nyl-wifiman-1.2.8/lib/wifiman-desktop/wg-quick
├── wg
├── wifiman-desktop.log
└── assets
    └── devices
```
