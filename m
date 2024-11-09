From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update aardvark-dns to 1.13.1 to fix IPv6 addresses with % character in /etc/resolv.conf issue
Date: Sat, 09 Nov 2024 12:49:18 +0000
Message-ID: <354757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354757
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
aardvark-dns 1.13.0 [ does not support IPv6 links for local addresses in resolv.conf anymore](https://github.com/containers/aardvark-dns/issues/535).

### Steps To Reproduce
Steps to reproduce the behavior:
1. having a `/etc/resolv.conf` file with `%` characters in IPv6 addresses.
2. trying to reach a container from another within the same podman network by using its DNS name

### Expected behavior
Local DNS names to be reachable within a podman network.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@saschagrunert
@vdemeester

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241109.b5f67ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354757
