From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build with GCC 13 by using fmt_8 -> fmt_9. Fixes #281027
Date: Wed, 24 Jan 2024 12:51:43 +0000
Message-ID: <281858.c1908064201@nixpkgs.nixlore.dev>
In-Reply-To: <281858@nixpkgs.nixlore.dev>
References: <281858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1908064201
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, though I think you can split out the test changes into something like `nixos/tests/ceph: re-enable dashboard tests`.

They were disabled only because of the `cryptography` issue (commit 41b27d7f4b3d9609c5b80ca67925c5827322f00d), so it makes sense that the commit that fixes the `cryptography` issue also re-enables those tests.
