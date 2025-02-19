From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Be able to retroactively tag generations to keep around
Date: Wed, 19 Feb 2025 04:43:13 +0000
Message-ID: <383693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383693
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Is your feature request related to a problem?

I am frustrated when, I have too many generations on my bootloader **SO** I apply a configuration limit, with options with systemd-boot or grub. But I am frustrated when I cannot keep a generation I want to keep.

## Proposed solution

I like what configurationLimit does, with systemd-boot for example, except there are certain stable generations I would like to keep on my system, whether or not a certain package or service worked, or for a whole host of other reasons. A lot of times I realize this after I made a new generation, which is why the retroactive part of tagging was suggested and the current things for tagging are purely cosmetic, and does not have much functional purposes, I propose to change this, with the ability to keep tagged generations from being deleted due to the configurationLimit being exceeded (maybe unless said otherwise).

TLDR:
I propose two things:

- Tag generations retroactively
- Tagged generations are not deleted or hidden from the boot menu if they exceed configurationLimit (or any equivalent)

## Alternative solutions

There are no alternative solutions I could think of at the moment.

## Checklist

- [ .] checked [latest Nix manual] \([source])
- [ .] checked [open feature issues and pull requests] for possible duplicates

[latest Nix manual]: https://nixos.org/manual/nix/unstable/
[source]: https://github.com/NixOS/nix/tree/master/doc/manual/source
[open feature issues and pull requests]: https://github.com/NixOS/nix/labels/feature

---

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383693
