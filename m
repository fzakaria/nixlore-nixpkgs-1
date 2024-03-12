From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Avoid top-level `with` in `lib/tests/misc.nix`
Date: Tue, 12 Mar 2024 11:20:48 +0000
Message-ID: <295158.c1991416110@nixpkgs.nixlore.dev>
In-Reply-To: <295158@nixpkgs.nixlore.dev>
References: <295158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295158#issuecomment-1991416110
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The other alternative that is strictly more readable than the status quo are qualified names (`lib.thing`). We discussed this on one of the other related PRs. @Infinisil opted to go ahead with this pattern, and given that's slightly more performant, and that the qualified calls require more nuanced discussion and more involved code changes to keep the character noise low, I think, while not optimal, it's sensible to proceed and fix forward.

I'd also argue that setting an example for allowing net-positive changes without too much fuzz is valuable psychologically and helps retain and attract contributors, and from those graduate more maintainers. And we need more of those to do the nuanced discussion to curate more involved changes.
