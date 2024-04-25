From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: move tooling that's used within nixos and nixpkgs in-tree
Date: Thu, 25 Apr 2024 11:30:40 +0000
Message-ID: <306721.c2076967198@nixpkgs.nixlore.dev>
In-Reply-To: <306721@nixpkgs.nixlore.dev>
References: <306721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306721#issuecomment-2076967198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely not!

The nixpkgs tree is already filled with multiple projects which shouldn't be in here like yarn2nix.
This not only makes PRing them hard and requires to clone nixpkgs for every contributor but also makes issue tracking, release management and probably more unnecessarily hard. We can always track patches for critical fixes.
The correct move would be to move them out but keep them in the NixOS org or at least in nix-community.
For nix-update I would suggest to move that to nix-community.
