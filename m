From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: replace fetchpatch with fetchpatch2
Date: Sat, 04 Oct 2025 15:39:03 +0000
Message-ID: <406131.c3368364151@nixpkgs.nixlore.dev>
In-Reply-To: <406131@nixpkgs.nixlore.dev>
References: <406131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406131#issuecomment-3368364151
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy Did the original fetchpatch filter out index lines before? It looks like it doesn't currently: https://github.com/NixOS/nixpkgs/pull/447614#discussion_r2393487949.

As far as I can tell, `fetchpatch2` is nearly identical to `fetchpatch`, the only difference being the version of patchutils used.

If this was always an issue that we just didn't notice until `fetchpatch2`, I don't think it makes sense to hold back / revert updates to `fetchpatch2`.
