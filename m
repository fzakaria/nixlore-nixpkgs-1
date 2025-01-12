From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Soteria systemd service does not start
Date: Sun, 12 Jan 2025 21:25:16 +0000
Message-ID: <373290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373290
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Soteria service fails, error `Failed to start Soteria, Polkit authentication agent for any desktop environment`

## Steps to reproduce

Steps to reproduce the behavior:

1. enable soteria in config
2. (might not be necessary for every WM: set `systemd.targets."graphical".aliases = ["graphical-session.target"];`)
3. `nixos-rebuild switch`
4. (might not be necessary if already running: `systemctl --user start polkit-soteria`)
5. `systemctl --user status polkit-soteria` shows errors

## Expected behavior

Soteria not failing

## Screenshots

N/A

## Additional context
Using swaywm, nixos unstable

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.70, NixOS, 25.05 (Warbler), 25.05.20250110.130595e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/cginla74w7h4gln9b3mva6l4nmj6gj30-source`

## Notify maintainers

@johnrtitor

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373290
