From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmobar: mutually recursive outputs with znver3 cpu microarch enabled and llvm backend
Date: Mon, 22 Sep 2025 20:02:30 +0000
Message-ID: <414362.c3321264861@nixpkgs.nixlore.dev>
In-Reply-To: <414362@nixpkgs.nixlore.dev>
References: <414362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414362#issuecomment-3321264861
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned on the PR, this looks to be a variant of https://github.com/NixOS/nixpkgs/issues/140774 though I do not know why dead code elimination doesn't occur here. IIRC DCE only works in GHC for certain backends by more or less accident, but it is much too useful for us to pass up.

That wherefrom isn't working is interesting, but I can't really speak on it. Maybe @TeofilC has more insights.
