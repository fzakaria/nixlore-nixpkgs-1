From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nbmake: disable parallelism
Date: Wed, 01 Jan 2025 14:58:27 +0000
Message-ID: <369950.c2567040387@nixpkgs.nixlore.dev>
In-Reply-To: <369950@nixpkgs.nixlore.dev>
References: <369950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369950#issuecomment-2567040387
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (by the way where do you see that table with eval columns and package rows? What I did before is go on hydra.nixos.org -> nixpkgs -> trunk -> choose an eval -> search for package)

Instead of choosing an eval, select the jobs tab and search there across multiple evals.

> I think we should keep https://github.com/NixOS/nixpkgs/commit/c8cc094c305b2408f69f92e3b60150501466f740 for local builds, it would only cost us about an extra minute of build time.

Can we drop the pytest-xdist dependency instead?
