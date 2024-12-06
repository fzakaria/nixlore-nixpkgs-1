From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: 19.0.2 -> 19.1
Date: Fri, 06 Dec 2024 01:14:39 +0000
Message-ID: <359934.c2521871343@nixpkgs.nixlore.dev>
In-Reply-To: <359934@nixpkgs.nixlore.dev>
References: <359934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359934#issuecomment-2521871343
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-359934-to-release-24.05 origin/release-24.05
cd .worktree/backport-359934-to-release-24.05
git switch --create backport-359934-to-release-24.05
git cherry-pick -x 8872fb10ac344b4f880e3a6ed7d59ee95c681aa8
```
