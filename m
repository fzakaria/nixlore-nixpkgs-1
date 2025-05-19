From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 25.02 -> 25.05
Date: Mon, 19 May 2025 06:34:54 +0000
Message-ID: <407974.c2889785744@nixpkgs.nixlore.dev>
In-Reply-To: <407974@nixpkgs.nixlore.dev>
References: <407974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407974#issuecomment-2889785744
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407974-to-release-24.11 origin/release-24.11
cd .worktree/backport-407974-to-release-24.11
git switch --create backport-407974-to-release-24.11
git cherry-pick -x a1a253ef84184cda105977673fa79bdb75386953
```
