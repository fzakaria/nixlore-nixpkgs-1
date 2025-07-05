From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: fix build by downgrading to python 3.12
Date: Sat, 05 Jul 2025 17:33:41 +0000
Message-ID: <422222.c3039458967@nixpkgs.nixlore.dev>
In-Reply-To: <422222@nixpkgs.nixlore.dev>
References: <422222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422222#issuecomment-3039458967
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah... I have tried to do EXTERNAL thing, but it seems like some work is needed, not just adding a dependency and adding cmake flags.

So my suggestion will (hopefully) fix this problem in the future, but pinning to python3.12 for now is not necessarily a bad idea. We can always unpin later.
