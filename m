From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix missing patch for Ceph with dmcrypt
Date: Sat, 31 Aug 2024 15:51:54 +0000
Message-ID: <335684.rc1739765409@nixpkgs.nixlore.dev>
In-Reply-To: <335684.rc1739721558@nixpkgs.nixlore.dev>
References: <335684@nixpkgs.nixlore.dev> <335684.rc1739721558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335684#discussion_r1739765409
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix b/nixos/tests/ceph-single-node-bluestore-dmcrypt.nix

@dotlambda It was a direct cherry-pick from https://github.com/NixOS/nixpkgs/pull/336580/checks where all checks passed. I'm not sure why the check didn't run there.

Should I make a PR to fix it?
