From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf: 135.0-1 -> 135.0.1-1
Date: Tue, 04 Mar 2025 10:04:56 +0000
Message-ID: <386426.c2696917278@nixpkgs.nixlore.dev>
In-Reply-To: <386426@nixpkgs.nixlore.dev>
References: <386426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386426#issuecomment-2696917278
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-386426-to-release-24.11 origin/release-24.11
cd .worktree/backport-386426-to-release-24.11
git switch --create backport-386426-to-release-24.11
git cherry-pick -x 7ce11f384f65e1bf2a30b2e15dad0c69429f66d1 2313e1d57e1b8a379f8eb69acea50faae5c6f1ab
```
