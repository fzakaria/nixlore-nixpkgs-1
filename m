From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testEqualContents: Fix diffoscope false positive
Date: Mon, 31 Mar 2025 16:05:54 +0000
Message-ID: <393381.c2766703347@nixpkgs.nixlore.dev>
In-Reply-To: <393381@nixpkgs.nixlore.dev>
References: <393381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393381#issuecomment-2766703347
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should be fixed upstream in https://diffoscope.org/news/diffoscope-292-released (starting with version 293).
nixos-24.11 is currently at 283, unstable at 289.
Changelog: https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/master/debian/changelog?ref_type=heads
