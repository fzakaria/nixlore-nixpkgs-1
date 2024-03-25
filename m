From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpt4all: GPU not detected
Date: Mon, 25 Mar 2024 19:53:42 +0000
Message-ID: <298997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298997
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I tried out the gpt4all package. It works only with CPU, which is a bit slow.

Did it ever work with GPU (e.g. with Nvidia, CUDA)?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -I nixpkgs=channel:nixos-unstable -p gpt4all`
2. `gpt4all`

### Expected behavior
package supports all features, like GPU acceleration

### Screenshots
![Screenshot from 2024-03-25 20 41 07](https://github.com/NixOS/nixpkgs/assets/91113/92b672d4-cffc-4e2b-8020-e1ef390a5ce8)

### Additional context
I have an AMD RX 6600 XT. amdgpu driver. Vulkan works, Rocm works

### Notify maintainers

@drupol @polygon

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0, NixOS, 23.11 (Tapir), 23.11.5353.878ef7d9721b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298997
