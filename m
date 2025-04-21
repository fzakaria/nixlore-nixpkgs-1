From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 05:01:55 +0000
Message-ID: <400430.c2817638404@nixpkgs.nixlore.dev>
In-Reply-To: <400430@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#issuecomment-2817638404
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 400430 --package libapparmor --package dbus --package apparmor-parser --package apparmor-bin-utils --package nixosTests.apparmor --package apparmor-pam --package apparmor-teardown --package apparmor-utils --package systemd`

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.apparmor

  :white_check_mark: 16 packages built:

- apparmor-bin-utils
- apparmor-pam
- apparmor-parser
- apparmor-teardown
- apparmor-utils
- dbus
- dbus.debug (dbus.debug.debug, dbus.debug.dev, dbus.debug.doc, dbus.debug.lib, dbus.debug.man)
- dbus.dev (dbus.dev.debug, dbus.dev.dev, dbus.dev.doc, dbus.dev.lib, dbus.dev.man)
- dbus.doc (dbus.doc.debug, dbus.doc.dev, dbus.doc.doc, dbus.doc.lib, dbus.doc.man)
- dbus.lib (dbus.lib.debug, dbus.lib.dev, dbus.lib.doc, dbus.lib.lib, dbus.lib.man)
- dbus.man (dbus.man.debug, dbus.man.dev, dbus.man.doc, dbus.man.lib, dbus.man.man)
- libapparmor
- systemd
- systemd.debug (systemd.debug.debug, systemd.debug.dev, systemd.debug.man)
- systemd.dev (systemd.dev.debug, systemd.dev.dev, systemd.dev.man)
- systemd.man (systemd.man.debug, systemd.man.dev, systemd.man.man)
