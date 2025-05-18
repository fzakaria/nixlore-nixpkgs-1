From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{griffe,mkdocs-autorefs,mkdocstrings}: update
Date: Sun, 18 May 2025 19:45:27 +0000
Message-ID: <403354.c2889174877@nixpkgs.nixlore.dev>
In-Reply-To: <403354@nixpkgs.nixlore.dev>
References: <403354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403354#issuecomment-2889174877
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-403354-to-release-25.05 origin/release-25.05
cd .worktree/backport-403354-to-release-25.05
git switch --create backport-403354-to-release-25.05
git cherry-pick -x d923e62ef138717e57b0ead1c3316201d2575498 c1a5068d8e4828cc2191f603e0a9cfb375318ab1 52f7508c527dcdf1a354992902dfa1c6f03d1620 2ac7327362ecd18877d6339ecef27960db68a74c dafea017b52389c865332e36b39d5343ddb4874c
```
