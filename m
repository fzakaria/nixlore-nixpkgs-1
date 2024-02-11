From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: 2024-01-28T22-35-53Z -> 2024-01-31T20-20-33Z
Date: Sun, 11 Feb 2024 03:52:24 +0000
Message-ID: <286211.c1937413670@nixpkgs.nixlore.dev>
In-Reply-To: <286211@nixpkgs.nixlore.dev>
References: <286211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286211#issuecomment-1937413670
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-286211-to-release-23.11 origin/release-23.11
cd .worktree/backport-286211-to-release-23.11
git switch --create backport-286211-to-release-23.11
git cherry-pick -x 594ee46dd0660f62e221e496aab00d4ce2f84b83 9cb56d620abc0c9d3939a1aa7235c9a6fa65e6c5
```
