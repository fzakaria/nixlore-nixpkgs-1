From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Thu, 08 Aug 2024 21:33:12 +0000
Message-ID: <264126.c2276689481@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2276689481
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StefanoDeVuono Admittedly I'm lacking the motivation to see such a PR through — even if the bug with `/tmp` was fixed, the LaTeX interface in [`tropical.lib`](https://github.com/Singular/Singular/blob/a1ac996d26e5c02ba18ad54e412b5ff32d1eb162/Singular/LIB/tropical.lib#L1857) is probably overdue for a rewrite anyway. I initially patched in the xdg-open shim for macOS, then I realized macOS dropped Postscript support a year ago. I could bundle in Ghostscript, but it seemed like an increasingly convoluted solution to support a very niche feature.

I don't mean to discourage you from fixing it upstream though... maybe reach out to the Gentoo Sage maintainer who opened the issue?

(I'm also going to be AFK for the next two weeks, if this PR gets reviewed in that time. Would love to see this land before the upgrade to 10.4!)
