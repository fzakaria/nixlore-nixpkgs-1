From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Sat, 08 Aug 2026 05:32:46 +0000
Message-ID: <420575.c5224740118@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-5224740118
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge 

AFAIK there has not been recent discussion. Although I think some companies have internally adopted an approach similar to this PR for CVE tracking purposes.

There is much debate regarding how adding attributes to the drv can cause more rebuilds but nothing prevents derivations from being dependent on other derivations’ meta (e.g. lib.getExe). IMO the root purpose of this PR is to expose CPE data that's (nearly) only as unstable as the package’s name and version. (Although I may be a bit behind on the current state of the meta identifiers PR series.)


This is not urgent from my perspective anymore although I am happy to fix it up if there is interest.

Alternatively, I'm happy to explore the sidecar concept. I have a few ideas but need to dig into the Nix internals.
