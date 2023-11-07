From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `setBuildTargets` work in more cases
Date: Tue, 07 Nov 2023 10:58:11 +0000
Message-ID: <265925.c1798277134@nixpkgs.nixlore.dev>
In-Reply-To: <265925@nixpkgs.nixlore.dev>
References: <265925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265925#issuecomment-1798277134
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setBuildTargets` should not disable tests; that's why we have differing functions for the purposes.

I agree that `setBuildTargets` is suboptimal in some respects, but I'd rather address that at the root by improving the builder's knowledge of the targets. Unfortunately, here we are limited by Cabal's bugs/behavior.
