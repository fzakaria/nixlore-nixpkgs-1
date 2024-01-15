From: "ajmasia" <ajmasia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mullvad VPN block all connections when install as NixOS service
Date: Mon, 15 Jan 2024 10:22:41 +0000
Message-ID: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102
X-GitHub-Login: ajmasia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have updated my configuration flake to the latest version of nixpkgs unstable. When using the mullvad-vpn service, it becomes impossible to access both the local network and the internet. Mullvad blocks all connections and they are only possible if you connect to the VPN

github:NixOS/nixpkgs/9b19f5e77dd906cb52dade0b7bd280339d2a1f3d

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable mullvad-vpn service in my config using mullvad-vpn package
```nix
    mullvad-vpn = {
      enable = false;

      package = pkgs.mullvad-vpn;
    };
```
2. Rebuild system
3. Imposible access to local network and internet

### Expected behavior
System can access to my networks and internet

### Additional context
I'm using nix falkes with unstable nixpkgs

### Notify maintainers

@Br1ght0ne @ymarkus @ataraxiasjel @arcuru

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 24.05 (Uakari), 24.05.20240113.9b19f5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(ajmasia): `"home-manager-22.11.tar.gz"`
 - channels(root): `"nixos-22.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
 ```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281102
