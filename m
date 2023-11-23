From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: November bumps: (8.1.26, 8.2.13, 8.3.0)
Date: Thu, 23 Nov 2023 20:17:32 +0000
Message-ID: <269393.c1824873318@nixpkgs.nixlore.dev>
In-Reply-To: <269393@nixpkgs.nixlore.dev>
References: <269393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269393#issuecomment-1824873318
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-269393-to-release-23.05 origin/release-23.05
cd .worktree/backport-269393-to-release-23.05
git switch --create backport-269393-to-release-23.05
git cherry-pick -x ca7ec92f3d24432580a7964d1a0f5da57e08ba76 4b8b0fb9e6e2fa1e983812083d8189de913faa2b 169a3091446d6b3ee60f54a8bf1c1a2753c79c5e
```
