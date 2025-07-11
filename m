From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer{,-bin}: 2025.607.0 -> 2025.710.0
Date: Fri, 11 Jul 2025 09:40:22 +0000
Message-ID: <424127.c3061539667@nixpkgs.nixlore.dev>
In-Reply-To: <424127@nixpkgs.nixlore.dev>
References: <424127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424127#issuecomment-3061539667
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424127-to-release-25.05 origin/release-25.05
cd .worktree/backport-424127-to-release-25.05
git switch --create backport-424127-to-release-25.05
git cherry-pick -x 11f7489365a7cab51c7b367c6c40b28d23c830e1 9a44598bc0d29369e67adad3ffbd2f86c30fdbfd 39d0ad977c50ffc95df9f46fcd2c9ec21409e7e2
```
