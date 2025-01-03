From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cemu-ti: Fetch patch from upstream instead of using a modified version in-tree
Date: Fri, 03 Jan 2025 18:49:41 +0000
Message-ID: <354358.c2569670868@nixpkgs.nixlore.dev>
In-Reply-To: <354358@nixpkgs.nixlore.dev>
References: <354358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354358#issuecomment-2569670868
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Random PR review)

Looks entirely fine and safe from a visual review, but as of #356874 the package is marked as broken on x86_64-linux so I haven't been able to test the change. Looks like that problem is being tracked in #357141.

Either someone with the relevant permissions can merge it on the basis of being obviously safe, or it needs a review from someone who can build and test on a working platform, which I think is currently only aarch64-linux.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354358`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- cemu-ti
