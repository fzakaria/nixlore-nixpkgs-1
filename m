From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.9.2 -> 0.9.3
Date: Fri, 24 Jan 2025 06:44:03 +0000
Message-ID: <376216.c2611717903@nixpkgs.nixlore.dev>
In-Reply-To: <376216@nixpkgs.nixlore.dev>
References: <376216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376216#issuecomment-2611717903
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: This is a mass rebuild, because all nixos tests will now have to be rebuilt.
> 
> https://github.com/NixOS/nixpkgs/blob/4dfc61e9cd0c26b3bc3e6d6fac3ba10d18959fc4/nixos/lib/test-driver/default.nix#L11

Thank you for notifying me @mweinelt.
How come this very ruff bump is a mass rebuild while the previous one didn't seem to cause any problem ?
Was I missing the test rebuilds each single time for the past few days ? weeks ? months ?

What is the way forward, should we revert this PR ?
