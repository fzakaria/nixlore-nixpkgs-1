From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elmPackages.elm: use ghc96
Date: Sat, 06 Jan 2024 05:20:17 +0000
Message-ID: <277326.r1807247270@nixpkgs.nixlore.dev>
In-Reply-To: <277326@nixpkgs.nixlore.dev>
References: <277326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277326#pullrequestreview-1807247270
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The approach overall looks fine.   :+1:   The one comment I left is a little confusing, but is just about variable naming.

As a side-note, I think there's reasonable chance that elmi-to-json might build with ghc 9.n, and a tiny change elm-instrument also might.  So as a follow-up (separate from this PR), someone might want to try building those with newer ghc and possibly phasing out ghc810 completely.

Reviewed-by: avh4 <avh4@users.noreply.github.com>
