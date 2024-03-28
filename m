From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/strings: Add makeIncludePath
Date: Thu, 28 Mar 2024 17:45:20 +0000
Message-ID: <296237.c2025783086@nixpkgs.nixlore.dev>
In-Reply-To: <296237@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237#issuecomment-2025783086
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > hmm, the CI failure is strange, maybe it would be best to go back to using fake derivations instead of real ones.
> 
> The CI failure was caused by master being broken, it was not related, see [#274481 (comment)](https://github.com/NixOS/nixpkgs/pull/274481#issuecomment-2021307324). But yeah using fake derivations here sounds fine.
> 
> It would be great to test it a bit more thoroughly though, `getOutput` is non-trivial:
> 
> https://github.com/NixOS/nixpkgs/blob/2d96747851e5c635234001bbe482d445204fc57b/lib/attrsets.nix#L1762-L1765

Should I also test getOutput?
