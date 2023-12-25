From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: pull fix for `autoconf-2.72` pending upstream inclusion
Date: Mon, 25 Dec 2023 12:35:57 +0000
Message-ID: <276687.r1795876439@nixpkgs.nixlore.dev>
In-Reply-To: <276687@nixpkgs.nixlore.dev>
References: <276687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276687#pullrequestreview-1795876439
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't run `nixpkgs-review` on current hardware, but checked building `{,lib}sidplayfp` on aarch64-linux.

- Commit could potentially be changed to the now-merged https://github.com/libsidplayfp/libsidplayfp/commit/2b1b41beb5099d5697e3f8416d78f27634732a9e, but doesn't *really* matter since they're the same.
- The patch's `name` is potentially confusing, I would at least add a `-compat.patch` to it. More of a nit though, I potentially just care too much about that when I fetch patches.

Looks good-ish to me.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
