From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmus working partially on darwin
Date: Fri, 01 Dec 2023 20:41:33 +0000
Message-ID: <271523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271523
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm on macOS (sonoma, `14.1.1 (23B81)`) and my packages are managed by `home-manager`.

When I launch `cmus`, I get a few errors. The text is only in black and white, and I can't seem to switch between panes using `tab`.
Sadly, I didn't capture the three lines of minor errors and I'm unable to reproduce them. They seem to be related to decoders.

I'm filing this issue because cmus is known to work on darwin with the binary obtained with homebrew, so I'm suspecting something might be off in the nix package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p cmus -c fish`

### Expected behavior
- Theming should work
- Tab should work (for pane switching)
- shouldn't show error at startup

### Screenshots
not working (nix):
https://github.com/NixOS/nixpkgs/assets/87855546/7bffe72e-1190-4d8a-b36b-0e9101f1ebbd
working (brew) (please ignore the lyrics, that is a tmux pane): https://github.com/NixOS/nixpkgs/assets/87855546/c0a9706b-3495-4219-89ef-c096b7a3f307

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Thank you for your help :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271523
