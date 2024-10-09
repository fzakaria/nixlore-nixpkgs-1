From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-09-18
Date: Wed, 09 Oct 2024 01:43:43 +0000
Message-ID: <343115.c2401107115@nixpkgs.nixlore.dev>
In-Reply-To: <343115@nixpkgs.nixlore.dev>
References: <343115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343115#issuecomment-2401107115
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343115-to-release-24.05 origin/release-24.05
cd .worktree/backport-343115-to-release-24.05
git switch --create backport-343115-to-release-24.05
git cherry-pick -x a4eb2ac49f1fda386fc69d6c775d4bfd06e669dc a371dc4593c22cb633e7475cb423375856892ab2
```
