From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.86.0 -> 1.87.0
Date: Thu, 31 Jul 2025 10:58:25 +0000
Message-ID: <407444.c3139474499@nixpkgs.nixlore.dev>
In-Reply-To: <407444@nixpkgs.nixlore.dev>
References: <407444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407444#issuecomment-3139474499
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-407444-to-release-25.05 origin/release-25.05
cd .worktree/backport-407444-to-release-25.05
git switch --create backport-407444-to-release-25.05
git cherry-pick -x 3b58d0ac8533e58882c9b4e6e2ffe0fc4a300dbf 4efa2ff7a1c0343a0a253fb02c7725d119a4321c 1000a826ebc4b104746cb127852993ca3910efbd
```
