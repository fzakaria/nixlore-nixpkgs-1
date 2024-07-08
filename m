From: "sa7mon" <sa7mon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor: missing MyFamily option
Date: Mon, 08 Jul 2024 02:33:56 +0000
Message-ID: <325404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325404
X-GitHub-Login: sa7mon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Tor service is missing the `MyFamily` option for relays. There seems to be no way to set this.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Navigate to https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/security/tor.nix
2. Ctrl/Cmd+F for "MyFamily"
3. Observe no results

### Expected behavior
`MyFamily` should be an available option under `services.tor.settings` and should reflect the option documented in the Tor manual here: https://2019.www.torproject.org/docs/tor-manual.html.en#MyFamily

### Notify maintainers

@ju1m

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
dan@relay01:/etc/nixos/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4981.5b528f99f73c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05"`
 - channels(dan): `"nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325404
