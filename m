From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phel: 0.17.0 -> 0.18.0
Date: Sat, 26 Jul 2025 17:53:20 +0000
Message-ID: <416261.c3122184848@nixpkgs.nixlore.dev>
In-Reply-To: <416261@nixpkgs.nixlore.dev>
References: <416261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416261#issuecomment-3122184848
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416261-to-release-25.05 origin/release-25.05
cd .worktree/backport-416261-to-release-25.05
git switch --create backport-416261-to-release-25.05
git cherry-pick -x dba1c836ad45a1c5cb5a19c2b688bc7af5c5a7d9
```
