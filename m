From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.31.2 -> 1.31.4
Date: Thu, 12 Dec 2024 10:41:09 +0000
Message-ID: <364093.c2538515663@nixpkgs.nixlore.dev>
In-Reply-To: <364093@nixpkgs.nixlore.dev>
References: <364093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364093#issuecomment-2538515663
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
d697b384d57a5cb26ca5e600da02288a88f4cc9e is the first bad commit
commit d697b384d57a5cb26ca5e600da02288a88f4cc9e
Author: seth <getchoo@tuta.io>
Date:   Sat Nov 16 18:33:49 2024 -0500

    containerd: 1.7.23 -> 2.0.0

    This release contains breaking changes. See the full [containerd
    2.0](https://github.com/containerd/containerd/blob/main/docs/containerd-2.0.md)
    documentation for more

    Diff: https://github.com/containerd/containerd/compare/v1.7.23...v2.0.0

    Changelog: https://github.com/containerd/containerd/releases/tag/v2.0.0

 nixos/doc/manual/release-notes/rl-2505.section.md | 4 ++++
 pkgs/by-name/co/containerd/package.nix            | 4 ++--
```
So it appears to be  #356618 -- that's probably not surprising... I'll see if I get the time to figure out why it broke k8s later today
