From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.4.1 -> 1.4.2
Date: Sun, 04 May 2025 06:56:05 +0000
Message-ID: <403821.c2849045840@nixpkgs.nixlore.dev>
In-Reply-To: <403821@nixpkgs.nixlore.dev>
References: <403821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403821#issuecomment-2849045840
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can confirm that non UTF8 locale fails to run, but it appears to be true on 1.4.1 `543b1b12efc11d3235da40bb669eab426d8a25de` (on nixpkgs) or current HEAD `9bd618fd0eb92ae17202d3887f3a851494a8cd39` (on btop) so it is not really a regression on our side, no? It still better be running on non UTF8 though.

UPDATE: I misunderstood the original bug 1138, I thought non-utf8 locale can work.
But the bug is not working on UTF8 locale but the expecting locale string is too strict. the statement above is not correct.
