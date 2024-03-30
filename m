From: "13x1" <13x1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 06:06:31 +0000
Message-ID: <300028.c2027934748@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027934748
X-GitHub-Login: 13x1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Current HN discussion mentions that a lot of the older commits from this guy also look suspicious, across other projects and potentially as far as two years back. I don't want to alarm anyone, but I think this'll be a fun week.

FYI, should something be discovered in 5.4.3 ([also signed by the same person](https://web.archive.org/web/20240329182800/https://github.com/tukaani-project/xz/releases/tag/v5.4.3)), we need to change [pkgs/os-specific/linux/minimal-bootstrap/xz](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/minimal-bootstrap/xz/default.nix) too, because the bootstrap derivation doesn't depend on the derivation in this PR.
