From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Elisp updates to staging
Date: Mon, 26 Feb 2024 04:28:41 +0000
Message-ID: <291122.r1899936306@nixpkgs.nixlore.dev>
In-Reply-To: <291122@nixpkgs.nixlore.dev>
References: <291122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291122#pullrequestreview-1899936306
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

This diff is the the same as my local run of `update-from-overlay`.  

The overlay's Hydra [state][1] is also checked.  I think massive failures are not caused by this bump.

---

> Let's see if it closes https://github.com/NixOS/nixpkgs/issues/272019

I do not think so.  I propose a fix for that in https://github.com/NixOS/nixpkgs/pull/291416.

I removed the backport tag because:
1. it is not necessary to backport this
2. this bump may introduces breaking changes
3. the automatic backport will probably fail anyway since the stable release is out of sync with the unstable branch

[1]: https://hydra.nix-community.org/jobset/emacs-overlay/master/evals

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
