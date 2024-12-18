From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: ROCm/ROCK-Kernel-Driver
Date: Wed, 18 Dec 2024 18:10:22 +0000
Message-ID: <366242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366242
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Project description

https://github.com/ROCm/ROCK-Kernel-Driver/ is an out-of-tree alternative version of `amdgpu`

It is required by AMD's ROCm software stack for:

* Multi-GPU collective operations implemented in RCCL
* RDMA/Infiniband multi-node collective operations

Mainline `amdgpu` is partially supported and falls back to much slower transfer methods/requires disabling P2P memory copies.

ROCK-Kernel-Driver may depend on building on an RDMA supporting linux kernel, with `ib_peer_mem`.  
https://kernel.googlesource.com/pub/scm/linux/kernel/git/leon/linux-rdma/+/rdma-next  
https://git.launchpad.net/~ubuntu-kernel/ubuntu/+source/linux/+git/hirsute/commit/?id=e9eb90eb5e4a5aef6f516abbc720038fc0d1a139

## Metadata

* homepage URL: https://github.com/ROCm/ROCK-Kernel-Driver/
* source URL: https://github.com/ROCm/ROCK-Kernel-Driver/
* license: GPL2
* platforms: linux

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---

Related ROCM-Runtime issue about it not properly supporting mainline kernel DMABUF IPC: https://github.com/ROCm/ROCR-Runtime/issues/270

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366242
