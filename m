From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Tue, 23 Jan 2024 16:08:08 +0000
Message-ID: <281858.r1839210014@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#pullrequestreview-1839210014
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, though I think you can split out the test changes into something like `nixos/tests/ceph: re-enable dashboard tests`.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
