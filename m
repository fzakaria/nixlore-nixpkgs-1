From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] plasma5Packages.kinfocenter: fix with `--inherit-argv0`
Date: Sat, 24 May 2025 11:05:16 +0000
Message-ID: <410245.c2906774181@nixpkgs.nixlore.dev>
In-Reply-To: <410245@nixpkgs.nixlore.dev>
References: <410245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410245#issuecomment-2906774181
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410245-to-release-25.05 origin/release-25.05
cd .worktree/backport-410245-to-release-25.05
git switch --create backport-410245-to-release-25.05
git cherry-pick -x d3adf21163342b83acf6845b66c881098924e49d
```
