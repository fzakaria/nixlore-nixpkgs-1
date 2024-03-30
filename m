From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.gflanguages: 0.5.13 -> 5.0.4"
Date: Sat, 30 Mar 2024 02:33:15 +0000
Message-ID: <300144.c2027885015@nixpkgs.nixlore.dev>
In-Reply-To: <300144@nixpkgs.nixlore.dev>
References: <300144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300144#issuecomment-2027885015
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `nixpkgs-review` will fail on this PR, because `fontbakery` and its chain of Python dependencies are broken on master right now, for various different reasons. I'm looking at that but will send separate PRs for those breakages.
