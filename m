From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen: mark 4.16 as EOL
Date: Wed, 11 Dec 2024 02:32:26 +0000
Message-ID: <364095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364095
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xen 4.16 has reached its [end of life](https://xenbits.xen.org/docs/unstable/support-matrix.html). We don't build it, but considering the generic nature of the Xen builder, it's good to let downstreams using our builder know that their custom build of Xen 4.16 is now unsupported.

## Things done

- [x] Zero rebuilds.
- [x] No release notes, as we don't have Xen 4.16; NixOS' release cycle is much faster than Xen's.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/364095
base-commit: e812c28e811b53479f60ec4f4a4a0450dfb5a5ac
