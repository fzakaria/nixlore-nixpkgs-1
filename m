From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Sat, 11 May 2024 23:16:02 +0000
Message-ID: <291705.c2106054298@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-2106054298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok @samuela, I have tried my best to reduce the number of failing builds to an absolute minimum.
This was done by either fixing the actual issues, disabling failing tests or marking packages as broken. In the latter case, I made sure to report the failures upstream.
Some of the work has been done in (now merged) separate PRs, the rest is in this one.

I have nothing pending on this now, I am expecting your review. Feel free to merge if all of your concerns have been addressed. If not, I will be ready to address them as best as I can.

PS: sorry for the enormous amount of spam/pings on this thread.
PS2: [`python311Packages.bambi` is failing upstream too](https://github.com/NixOS/nixpkgs/issues/310940).
