From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libast: drop
Date: Mon, 09 Jun 2025 16:14:55 +0000
Message-ID: <415353.c2956260278@nixpkgs.nixlore.dev>
In-Reply-To: <415353@nixpkgs.nixlore.dev>
References: <415353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415353#issuecomment-2956260278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415353-to-release-25.05 origin/release-25.05
cd .worktree/backport-415353-to-release-25.05
git switch --create backport-415353-to-release-25.05
git cherry-pick -x c7999503b059c6cd08c642718409e337d4aee87e
```
