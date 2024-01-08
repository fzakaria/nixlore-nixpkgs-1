From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.systemd-manager outdated and crashes in Gnome 45.2 Wayland
Date: Mon, 08 Jan 2024 17:13:34 +0000
Message-ID: <279638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279638
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After reboot, while systemd units are still loading, if user clicks on Systemd-Manger extension the entire DE will crash and Gnome will force a log out of that user.

Moreover, Systemd-Manager is at v14 when v15 is out from the developer.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Restart Computer
2. After DE loads and user is logged in
3. Click on Systemd-Manager (while the systemd units [custom added systemd units by the user into the extension] are still loading for example "bitcoind")
4. DE crashes and forces log out

### Expected behavior
No crashing of DE and you should be able to see in Systemd-Manager the units that have not started without it crashing

### Notify maintainers

@piegamesde 

### Metadata

``` 
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.10, NixOS, 24.05 (Uakari), 24.05.20240106.46ae021`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/279638
