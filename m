From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `lib.callPackageWith`: Use abort again instead of throw and fix evaluation errors caused by it
Date: Mon, 08 Jan 2024 19:56:58 +0000
Message-ID: <278777.c1881732835@nixpkgs.nixlore.dev>
In-Reply-To: <278777@nixpkgs.nixlore.dev>
References: <278777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278777#issuecomment-1881732835
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yeah this is what I was anticipating with my previous message:

> Note that even after merging, new failures on master may be introduced from PRs that already passed CI.

In the future we should apply the [ratchet check](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/nixpkgs-check-by-name/README.md#ratchet-checks) idea I recently introduced for `pkgs/by-name` more widely. This would fix such problems.

For now we can only fix forward as these problems happen, I'll do so.
