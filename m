From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogihome: 1.23.2 -> 1.24.0
Date: Wed, 09 Jul 2025 09:31:21 +0000
Message-ID: <423730.r3000775745@nixpkgs.nixlore.dev>
In-Reply-To: <423730@nixpkgs.nixlore.dev>
References: <423730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423730#pullrequestreview-3000775745
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> nix run 'github:r-ryantm/nixpkgs/080d774e8e8f4bdd6d3ade68f79f5c297946c174#shogihome'
[2025-07-09T18:29:40.133] [INFO] app - start main process: linux /nix/store/a770rhjbqmxpz96s6l9z071hpcp11va6-electron-unwrapped-37.1.0/libexec/electron/electron 222046
[2025-07-09T18:29:40.134] [INFO] app - app: electron-shogi 1.24.0
[2025-07-09T18:29:40.134] [INFO] app - process argv: /nix/store/a770rhjbqmxpz96s6l9z071hpcp11va6-electron-unwrapped-37.1.0/libexec/electron/electron /nix/store/v6l14hwm70zq50sdn50dwsvzi53nl9mc-shogihome-1.24.0/share/lib/shogihome/resources/app.asar --ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --inherit-argv0
[2025-07-09T18:29:40.520] [INFO] app - on will-finish-launching
[2025-07-09T18:29:40.529] [INFO] app - create BrowserWindow
[2025-07-09T18:29:40.573] [INFO] app - load app URL
[2025-07-09T18:29:40.774] [INFO] app - start renderer process: APP_VERSION=1.24.0
[2025-07-09T18:29:40.795] [INFO] app - set language: ja
[2025-07-09T18:29:40.797] [INFO] app - mount app
```
https://github.com/user-attachments/assets/cc443ee4-7562-4c76-a1c5-7dd0ba572d63

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423730`
Commit: `080d774e8e8f4bdd6d3ade68f79f5c297946c174`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shogihome

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- shogihome

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- shogihome

Reviewed-by: kachick <kachick@users.noreply.github.com>
