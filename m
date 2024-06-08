From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.Spock-core: fix broken
Date: Sat, 08 Jun 2024 20:34:02 +0000
Message-ID: <316356.c2156174302@nixpkgs.nixlore.dev>
In-Reply-To: <316356@nixpkgs.nixlore.dev>
References: <316356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316356#issuecomment-2156174302
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've regenerated the relevant files and cherry-picked the result as fb516932c7bc35d583127976382597b1b7e597ca. Unfortunately I've forgotten to change the commit message to our guidelines. Be sure to match the commit message format prescribed by CONTRIBUTING.md next time.

Also, Haskell related changes usually go to the `haskell-updates` for testing prior to being merged into master. It's easier usually if the PR is already based on that branch.
