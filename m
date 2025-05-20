From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: fix .desktop name to fix service autostart option
Date: Tue, 20 May 2025 22:15:32 +0000
Message-ID: <409096.c2895955481@nixpkgs.nixlore.dev>
In-Reply-To: <409096@nixpkgs.nixlore.dev>
References: <409096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409096#issuecomment-2895955481
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-409096-to-release-25.05 origin/release-25.05
cd .worktree/backport-409096-to-release-25.05
git switch --create backport-409096-to-release-25.05
git cherry-pick -x deb960c1a136eb7fbbce37327f90d8c5fad6ebc3
```
