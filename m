From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: supergfxd is spamming about "Could not find dGPU"
Date: Thu, 14 Nov 2024 02:11:08 +0000
Message-ID: <355798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355798
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

```
Nov 13 20:08:52 zeph supergfxd[1812]: ERROR: get_runtime_status: Could not find dGPU
```

a lot of that, over and over.

on nixpkgs, current nixos-unstable: 76612b17

## Steps To Reproduce

Steps to reproduce the behavior:

(not sure what of these are required beyond "use supergfxd")

1. Use supergfxd
3. Have it set to Hybrid
3. Let the dGPU fire up

Meanwhile, I was just playing a game, and the GPU appears in `nvtop`.

cc: @K900 since I know you help package this and addressed a similar issue in the past.

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355798
