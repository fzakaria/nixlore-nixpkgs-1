From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 15:17:47 +0000
Message-ID: <413937.c2940433177@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940433177
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on KDE plasma. I don't really set anything weird so I have no idea why this happens.

```
$ NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#gitbutler --impure
2025-06-04T15:16:34.168254Z  INFO crates/gitbutler-tauri/src/main.rs:79: system git executable for fetch/push: "git"
2025-06-04T15:16:34.168457Z  INFO crates/gitbutler-tauri/src/main.rs:118: starting app version=0.14.19 name=GitButler
Gdk-Message: 17:16:34.553: Error 71 (Protocol error) dispatching to Wayland display.

$ nix run nixpkgs#rquickshare
set_up_logging: level: Info
2025-06-04T15:16:58Z  INFO rqs_lib: TcpListener on: 0.0.0.0:40767
2025-06-04T15:16:58Z  INFO rqs_lib::manager: TcpServer: service starting
2025-06-04T15:16:58Z  INFO rqs_lib::hdl::mdns: Broadcasting with: boomer
2025-06-04T15:16:58Z  INFO rqs_lib::hdl::ble: BleListener: service starting
2025-06-04T15:16:58Z  INFO rqs_lib::hdl::mdns: MDnsServer: service starting
Gdk-Message: 17:16:59.042: Error 71 (Protocol error) dispatching to Wayland display.

$ nix run nixpkgs#neohtop
Gdk-Message: 17:17:04.395: Error 71 (Protocol error) dispatching to Wayland display.
```
