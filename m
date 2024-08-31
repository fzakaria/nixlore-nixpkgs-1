From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix missing patch for Ceph with dmcrypt
Date: Sat, 31 Aug 2024 14:06:54 +0000
Message-ID: <335684.rc1739721558@nixpkgs.nixlore.dev>
In-Reply-To: <335684.patch.0cd631e61f7e@nixpkgs.nixlore.dev>
References: <335684@nixpkgs.nixlore.dev> <335684.patch.0cd631e61f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335684#discussion_r1739721558
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix b/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix

Why was this merged with a failing check? This new file should have been formatted with nixfmt.
