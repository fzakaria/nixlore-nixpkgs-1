From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulsar : could git-remote-https be broken?
Date: Wed, 10 Apr 2024 15:23:00 +0000
Message-ID: <303142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303142
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Install pulsar 109.0 on nixos stable

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pulsar 109.0 on nixos stable
2. Connect to github
3. Fetch
4. error fatal : 'remote-https' seem to be a git command, but could not be executed. could git-remote-https be broken?

### Expected behavior
Be able to fetch pull and push


### Notify maintainers
@COLAMAroro 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240406.e38d7cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303142
