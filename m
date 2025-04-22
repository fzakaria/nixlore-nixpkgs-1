From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 22 Apr 2025 03:28:50 +0000
Message-ID: <374771.c2819970542@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2819970542
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But as an Nvidia user, there are at least two other components that can't be read/loaded: the PCI ID database and the Nvidia Management Library:

@MerkuR-92  The PCI ID database path is hardcoded so I patched it to use the one from `/nix/store`. Did you even try the 0.7.2 version from this PR? I believe most of the errors from the log you posted were addressed (unless it's nvidia specific). In any case, please test the recent commit I pushed.
