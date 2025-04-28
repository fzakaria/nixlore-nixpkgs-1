From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: cleanup
Date: Mon, 28 Apr 2025 04:02:18 +0000
Message-ID: <402349.c2833923965@nixpkgs.nixlore.dev>
In-Reply-To: <402349@nixpkgs.nixlore.dev>
References: <402349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402349#issuecomment-2833923965
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-402349-to-release-24.11 origin/release-24.11
cd .worktree/backport-402349-to-release-24.11
git switch --create backport-402349-to-release-24.11
git cherry-pick -x d2ea370197adf214ca04ac767977899b3091ec94
```
