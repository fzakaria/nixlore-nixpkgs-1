From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binwalk: switch to a maintained fork?
Date: Tue, 11 Jun 2024 07:11:15 +0000
Message-ID: <319009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319009
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `binwalk`
- Latest released version: `2.4.1`

- Current version on the unstable channel: `2.3.4`
- Current version on the stable/release channel: `2.3.4`

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

The current binwalk upstream ceased to maintain the project after being acquired by Microsoft (https://github.com/ReFirmLabs/binwalk/issues/671), but there is a fork (https://github.com/OSPG/binwalk) continues the work, and one of the improvements of the fork is that the usage of `nose` is removed which made upgrading to newer Python possible.

Both [Arch](https://archlinux.org/packages/extra/any/binwalk/) and [Gentoo](https://packages.gentoo.org/packages/app-misc/binwalk) have made the switch.

Prior work: https://github.com/NixOS/nixpkgs/pull/311156

**Notify maintainers**

@k0ral

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319009
