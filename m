From: "nebunebu" <nebunebu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord-screenaudio logs out on close
Date: Mon, 11 Dec 2023 00:56:14 +0000
Message-ID: <273454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273454
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix

Have to login each time the app is opened.

### Expected behavior
Enter username and password on first login, close the app, reopen to previously logged in account.

### Additional context
I just switched to this nixpkg from the discord-screenaudio flatpak, which does not have this issue.

### Notify maintainers

@huantianad
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```sh

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.05 (Stoat), 23.05.5125.0561103cedb1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(nebu): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273454
