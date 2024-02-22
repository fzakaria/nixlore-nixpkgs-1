From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution: on Sway, adding a mail account fails with a strange error
Date: Thu, 22 Feb 2024 08:57:51 +0000
Message-ID: <290600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290600
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Attempting to set up a new mail account in Evolution results in a pop-up reading:
```
The name org.gnome.evolution.dataserver.Sources5 was not provided by any .service files
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Start up Evolution
```
nix run nixpkgs#evolution
```
2. Follow the e-mail setup wizard until the "Done" section.
3. Click "Apply" to finish the process
4. Observe the pop-up

### Expected behavior
Not that

### Screenshots
![2024-02-22T09_54_05_screenshot](https://github.com/NixOS/nixpkgs/assets/52001167/d31c371c-f7fb-4463-bff2-142515b26e9f)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@bobby285271 @hedning

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240129.97b17f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290600
