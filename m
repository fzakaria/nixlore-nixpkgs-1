From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: "initrd" is actually "initramfs"
Date: Mon, 08 Jul 2024 15:33:44 +0000
Message-ID: <325564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325564
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The NixOS "initrd" is actually an "initramfs" (cpio archive). I think we should use the correct name.

Some resources:
* https://www.kernel.org/doc/html/latest/filesystems/ramfs-rootfs-initramfs.html#what-is-initramfs
* https://en.wikipedia.org/wiki/Initial_ramdisk
* https://www.baeldung.com/linux/initrd-vs-initramfs#differences-between-initrd-and-initramfs

### Steps To Reproduce
1. See NixOS options and manual talk about "initrd"
2. But the "initrd" is actually "initramfs" (cpio archive).
3. ...

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325564
