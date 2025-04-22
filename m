From: "MerkuR-92" <MerkuR-92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 22 Apr 2025 07:55:27 +0000
Message-ID: <374771.c2820482955@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2820482955
X-GitHub-Login: MerkuR-92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MerkuR-92 The PCI ID database path is hardcoded so I patched it to use the one from `/nix/store`. Did you even try the 0.7.2 version from this PR? I believe most of the errors from the log you posted were addressed (unless it's nvidia specific). In any case, please test the recent commit I pushed.

Pardon my ignorance, but how do I install it?

Because adding `lact` to `environment.systemPackages`, I assume it will install the outdated version 0.6.
