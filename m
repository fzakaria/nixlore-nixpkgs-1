From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84: 8.4.1 -> 8.4.2
Date: Sat, 21 Dec 2024 15:25:55 +0000
Message-ID: <366736.c2558151333@nixpkgs.nixlore.dev>
In-Reply-To: <366736@nixpkgs.nixlore.dev>
References: <366736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366736#issuecomment-2558151333
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-366736-to-release-24.05 origin/release-24.05
cd .worktree/backport-366736-to-release-24.05
git switch --create backport-366736-to-release-24.05
git cherry-pick -x c10932abcf4b081aa5d7626833559d81571bc844
```
