From: "graysonhead" <graysonhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teamspeak_client Hotkey Binding not working
Date: Fri, 22 Dec 2023 20:42:51 +0000
Message-ID: <276136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276136
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Teamspeak3 Works for the most part, but you cannot bind hotkeys for push to talk. Normally in TS3 installs there is a `hotkey_helper` utility used by the client in `/usr/lib/teamspeak`, but it seems to be missing from the Nix derivation output. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install teamspeak_client 
2. Try to bind hotkey
3. Mouse buttons are recognized, but keyboard keys are not

### Expected behavior
You should be able to bind any hotkey

### Notify maintainers
@MarcWeber 
@Atemu 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20231220.d65bcea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276136
