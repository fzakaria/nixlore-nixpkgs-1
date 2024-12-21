From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: rename pacien -> euxane, update details
Date: Sat, 21 Dec 2024 20:21:06 +0000
Message-ID: <366143.c2558229729@nixpkgs.nixlore.dev>
In-Reply-To: <366143@nixpkgs.nixlore.dev>
References: <366143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366143#issuecomment-2558229729
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366143-to-release-24.11 origin/release-24.11
cd .worktree/backport-366143-to-release-24.11
git switch --create backport-366143-to-release-24.11
git cherry-pick -x 1dabc1f584b9df7a9734154b5ce25a82692b6863
```
