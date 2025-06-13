From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karakeep: 0.24.1->0.25.0
Date: Fri, 13 Jun 2025 21:43:35 +0000
Message-ID: <416487.c2971777347@nixpkgs.nixlore.dev>
In-Reply-To: <416487@nixpkgs.nixlore.dev>
References: <416487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416487#issuecomment-2971777347
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HritwikSinghal: I updated the hash based on my `nix flake prefetch` result and the pnpmDeps just by running it with lib.fakeHash. An empty (or just different) hash would have worked too. 

I added update script (after checking that it could deal with pnpmDeps), and a testVersion. But that doesn't help much when the CLI reports the wrong version :(. Filed a bug report upstream.
