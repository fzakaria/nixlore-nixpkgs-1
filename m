From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdc: 11.4.0 -> 13.2.0, bootstrap from gdc11
Date: Thu, 09 Nov 2023 06:29:14 +0000
Message-ID: <261947.r1721781153@nixpkgs.nixlore.dev>
In-Reply-To: <261947@nixpkgs.nixlore.dev>
References: <261947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261947#pullrequestreview-1721781153
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The logic this PR adds to `all-packages.nix`:
1. Should use conditionals (`isAtLeast12`, etc) instead of copying and pasting.
1. Does not belong in `all-packages.nix`.  We're trying to move stuff *out* of `all-packages.nix`, not add more of it there.

The rest of my review comments are less urgent.
