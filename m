From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cramjam: 2.8.2 -> 2.8.3
Date: Fri, 17 May 2024 13:51:13 +0000
Message-ID: <311584.c2117656380@nixpkgs.nixlore.dev>
In-Reply-To: <311584@nixpkgs.nixlore.dev>
References: <311584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311584#issuecomment-2117656380
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be failing intermittently across multiple architectures with the attached log.

It's always test_variants.py - I can't reproduce it even with the seeds in the logs, but I can get it to arbitrarily fail on my machine at times.

It's the same build failure I was seeing on 2.8.2 before I bumped it, but I mistakenly believed the bump was sufficient since it built locally and during the PR flow, and in a couple of subsequent hydra evaluations.

I'll remove the test for the moment until we know why it's flaky.

[cramjam_hydra.log](https://github.com/NixOS/nixpkgs/files/15350365/cramjam_hydra.log)
