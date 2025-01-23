From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swayfx-unwrapped
Date: Thu, 23 Jan 2025 19:08:23 +0000
Message-ID: <375862.c2610804008@nixpkgs.nixlore.dev>
In-Reply-To: <375862@nixpkgs.nixlore.dev>
References: <375862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375862#issuecomment-2610804008
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah but swayfx is c++ with a different structure to sway's codebase which is c, there's not really a clear translation. I wrote a(n incorrect) patch for my own config just to get things building (though I don't care that it's incorrect since I don't use touchpads anyway).

The patch to upstream sway does apply cleanly and passes the test suite too. And with `fetchpatch` we can just pull in the patch from the sway repo without including a patch locally in nixpkgs.
