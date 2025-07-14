From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add CUDA contributing section
Date: Mon, 14 Jul 2025 06:05:11 +0000
Message-ID: <414612.c3067947601@nixpkgs.nixlore.dev>
In-Reply-To: <414612@nixpkgs.nixlore.dev>
References: <414612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414612#issuecomment-3067947601
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414612-to-release-25.05 origin/release-25.05
cd .worktree/backport-414612-to-release-25.05
git switch --create backport-414612-to-release-25.05
git cherry-pick -x 91e91bc5963bb23f3f1e17916deb3495701f52b8 be7e126e474c29cefe66070743d001404b257fe0
```
