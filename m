From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package set standardization
Date: Tue, 08 Aug 2023 04:50:30 +0000
Message-ID: <295031.c1988792782@nixpkgs.nixlore.dev>
In-Reply-To: <295031@nixpkgs.nixlore.dev>
References: <295031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295031#issuecomment-1988792782
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently had the chance to think about how I'd design a new package set: https://github.com/NixOS/nixpkgs/pull/235614. Afaik the only thing missing is cross compilation support.

I think we can treat this as separate from NixOS/nixpkgs#295046 because this can be much smaller in scope. We can still have various override mechanism, but at least they'd be consistent between package sets.
