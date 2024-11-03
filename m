From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] haskellPackages: update stackage and hackage
Date: Sun, 03 Nov 2024 12:06:19 +0000
Message-ID: <351154.c2453403283@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154#issuecomment-2453403283
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn From what I can tell all important regressions have been fixed (mergeable and maintained succeed locally), but you should probably have another look before merging. The `ghcHEAD` aarch64-linux issue is annoying, but isn't urgent, I'll find a solution soon. We could downgrade `MicroHs` to fix it, but it is fixed in the next release, so probably a waste of time (as long as we remember to unmark it broken)v.
