From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: amdgpu-proprietary
Date: Sun, 17 Mar 2024 07:59:17 +0000
Message-ID: <296585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296585
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

AMD provides their own compiled binaries of their Radeon and Radeon pro GPU drivers.

https://www.amd.com/en/support/linux-drivers

Their official website only links executables compiled for Ubuntu (deb), RHEL (rpm) and SLED distros.

Although the kernel AMDGPU drivers are stable and very usable, it would be nice to install the proprietary drivers to gain the full performance out of the hardware. 

rocm, amdgpu packages are already available in nixpkgs. This proposed package amdgpu-proprietary will serve as a metapackage to install all the required drivers such as Vulkan, OpenCL, ROCM stack. 

**Metadata**

* homepage URL: https://www.amd.com/en/support/linux-drivers
* source URL: https://repo.radeon.com/amdgpu-install/
* license: non-free
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296585
