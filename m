From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-sat: 0.1.7.dev1 -> 0.1.8.dev17
Date: Tue, 17 Jun 2025 13:22:53 +0000
Message-ID: <408996.c2980373420@nixpkgs.nixlore.dev>
In-Reply-To: <408996@nixpkgs.nixlore.dev>
References: <408996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408996#issuecomment-2980373420
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I don't have access to a darwin machine, I can't replicate or fix this. However, looking at hydra builds, it looks like non-linux builds have already been broken before this PR ([`x86_64-darwin`](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python313Packages.python-sat.x86_64-darwin), [`aarch64-darwin`](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python313Packages.python-sat.aarch64-darwin), and even [`i686-linux`](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python313Packages.python-sat.i686-linux)).
I'll mark these targets as known bad, for lack of a better solution for now.
