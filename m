From: "ravioli1369" <ravioli1369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS installer: Waiting for 1 module(s) timeout
Date: Tue, 07 May 2024 02:08:19 +0000
Message-ID: <309706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309706
X-GitHub-Login: ravioli1369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The NixOS installer shows a loading icon saying its waiting for 1 module. This typically lasts for 400-500 seconds (refer screenshots) before it ends up failing and saying that my system is not connected to the internet, then proceeds with the installation. My system however **is connected to the internet**, and this issue is being written on the live installer itself. This does not resolve even if I close and reopen the installer.

### Steps To Reproduce

1. It simply occurs every time I boot into the live USB. I am using the latest Gnome installer (the recommended one) from the website: https://nixos.org/download/
  


### Expected behavior
1. It should timeout within a minute if it can't detect a working connection. 
2. It should be detecting the connection upon restart of the installer at least.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/81402844/5f75ffbd-6611-483a-9b1f-34a7981f0108)
![image](https://github.com/NixOS/nixpkgs/assets/81402844/4b5b0af7-32f4-48e0-9a03-250e502f4b98)


### Notify maintainers
@vlinkz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[nixos@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.90, NixOS, 23.11 (Tapir), 23.11.6869.651b4702e27a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11.6869.651b4702e27a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309706
