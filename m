From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.13.0 -> 0.13.2
Date: Fri, 09 Feb 2024 00:34:51 +0000
Message-ID: <286744.c1935147204@nixpkgs.nixlore.dev>
In-Reply-To: <286744@nixpkgs.nixlore.dev>
References: <286744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286744#issuecomment-1935147204
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-286744-to-release-23.11 origin/release-23.11
cd .worktree/backport-286744-to-release-23.11
git switch --create backport-286744-to-release-23.11
git cherry-pick -x 4907af498673ae5763d81eaa35c7a811c0b9a74a
```
