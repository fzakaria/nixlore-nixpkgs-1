From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: split dbus into dbus-utils and dbus-daemon for dbus-broker
Date: Sun, 31 Mar 2024 11:10:36 +0000
Message-ID: <300458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300458
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Splitting `dbus` into `dbus-utils` and `dbus-daemon` was done when [Fedora introduced `dbus-broker` as a default](https://fedoraproject.org/wiki/Changes/DbusBrokerAsTheDefaultDbusImplementation).

Currently, when switching to `services.dbus.implementation = "broker"`, previously installed tools such as `dbus-monitor` or `dbus-update-activation-environment` are missing.

Discussed at Discourse for setting [dbus-broker the default](https://discourse.nixos.org/t/would-it-be-feasible-to-make-dbus-broker-the-default-dbus-implementation/41760/17).

---

Add a :+1: [reaction] to [issues you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300458
