From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pdns: 4.9.1 -> 4.9.2
Date: Sat, 08 Feb 2025 01:47:06 +0000
Message-ID: <345153.c2644419066@nixpkgs.nixlore.dev>
In-Reply-To: <345153@nixpkgs.nixlore.dev>
References: <345153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345153#issuecomment-2644419066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-345153-to-release-24.11 origin/release-24.11
cd .worktree/backport-345153-to-release-24.11
git switch --create backport-345153-to-release-24.11
git cherry-pick -x 233bb8b029d6a498dc33b5b222ed7e9a9fe7a3c7 61f358e46a52b9e7c7ddd51f3336665647218b67 0b3959c4240691288927366cc254f0a151ee4569 417ef8781d22ddce64a919a03bc6a748db590e02 fcde12caebb1bdd5a8e703c51f0952dbb24a90eb
```
