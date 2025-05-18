From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: replace fetchpatch with fetchpatch2
Date: Sun, 18 May 2025 22:33:01 +0000
Message-ID: <406131.r2849106143@nixpkgs.nixlore.dev>
In-Reply-To: <406131@nixpkgs.nixlore.dev>
References: <406131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406131#pullrequestreview-2849106143
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, late to the party.

I notice that there is one remaining [fetchpatch](https://github.com/NixOS/nixpkgs/blob/5d3eb3a45b9618e352a2698c415c7108fae30af2/pkgs/README.md?plain=1#L1024) which needs to be replaced.

Some known issue of `fetchpatch` and `fetchpatch2` are listed [here][1].  Note that there are issues that **only** `fetchpatch2` has, such as https://github.com/NixOS/nixpkgs/issues/257446.

[1]: https://github.com/NixOS/nixpkgs/issues/266556
