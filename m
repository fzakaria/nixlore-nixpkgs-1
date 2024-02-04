From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.34 -> 1.0.35
Date: Sun, 04 Feb 2024 15:03:58 +0000
Message-ID: <286258.c1925786347@nixpkgs.nixlore.dev>
In-Reply-To: <286258@nixpkgs.nixlore.dev>
References: <286258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286258#issuecomment-1925786347
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-286258-to-release-23.11 origin/release-23.11
cd .worktree/backport-286258-to-release-23.11
git switch --create backport-286258-to-release-23.11
git cherry-pick -x 1360af01110c87613116db7917bc447e88b3ca10
```
