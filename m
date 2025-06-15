From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin, firefox-devedition-bin: remove
Date: Sun, 15 Jun 2025 06:31:29 +0000
Message-ID: <414510.c2973533766@nixpkgs.nixlore.dev>
In-Reply-To: <414510@nixpkgs.nixlore.dev>
References: <414510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414510#issuecomment-2973533766
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414510-to-release-25.05 origin/release-25.05
cd .worktree/backport-414510-to-release-25.05
git switch --create backport-414510-to-release-25.05
git cherry-pick -x e048bd23c4078cc7e669c3dcdffac72b70232005
```
