From: "mode89" <mode89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_nvidia-container-toolkit_1.9.0_=E2=86=92_1.14.3?=
Date: Tue, 05 Dec 2023 10:27:44 +0000
Message-ID: <272235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272235
X-GitHub-Login: mode89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `nvidia-container-toolkit`
- Latest released version: `1.14.3`

- Current version on the unstable channel: `1.9.0`
- Current version on the stable/release channel: `1.9.0`

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@GTrunSec
@aaronjheng
@cpcloud

Latest nvidia driver [introduces `libnvidia-gpucomp.so` library](https://forums.developer.nvidia.com/t/new-driver-component-libnvidia-gpucomp/267060), which `libGLX_nvidia.so` is linked against. [`nvidia-container-toolkit` of version `1.14.0` is required](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/release-notes.html#id4) for inclusion of `libnvidia-gpucomp.so` into a container. Without it, OpenGL inside container is broken.

-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272235
