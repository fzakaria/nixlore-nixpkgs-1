From: "vindard" <vindard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.33.10 -> 0.33.12
Date: Sat, 27 Apr 2024 15:19:07 +0000
Message-ID: <306333.c2080887980@nixpkgs.nixlore.dev>
In-Reply-To: <306333@nixpkgs.nixlore.dev>
References: <306333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306333#issuecomment-2080887980
X-GitHub-Login: vindard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get a hash mismatch when building `yarn-deps` on `aarch64-darwin`. I don't think this is reproducible between systems unfortunately.

I just got my hands on a Mac system today. Will test and see if I can figure out how to fix.

_Edit: I was able to reproduce the exact incorrect Darwin hash from CI on `aarch64-darwin` as well. I tried a few simple things, but I think I'm out of my depth with this one. Closing until someone comes along with a better solution for this._
