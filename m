From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virglrenderer: Expose Venus and AMDGPU native context support as options
Date: Wed, 05 Feb 2025 01:10:09 +0000
Message-ID: <379454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379454
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 1.10, virglrenderer has supported both [Venus](https://docs.mesa3d.org/drivers/venus.html) and AMDGPU native context support for accelerated Vulkan and native AMDGPU driver support with Linux guests using QEMU etc.

It would be nice to see these options exposed as an option in virglrenderer, although not all of the dependencies are in place for AMDGPU native context at the moment (although the option can perhaps still be enabled on the virglrenderer side at least for use in the near future).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379454
