From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Warning during kernel build
Date: Thu, 01 Aug 2024 23:13:48 +0000
Message-ID: <331632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331632
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building 6.10.2, I got a massive amount of warnings like this:

```
LD [M]  arch/x86/events/amd/amd-uncore.ko
cc1: warning: /nix/store/4aa0bwr93jdh1bj0l2pjzfmzyw869wg2-linux-6.10.2.tar.xz: not a directory
```

I'm not sure if this is an upstream issue or something we do in nixpkgs, I can try a kernel build outside nix to check, but I won't be able to do that before another week, so I already wanted to post this here.

Ping @K900 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331632
