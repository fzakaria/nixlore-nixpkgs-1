From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: 9.5.10 -> 9.5.11 [move to by-name]
Date: Wed, 16 Oct 2024 18:01:06 +0000
Message-ID: <348709.c2417537039@nixpkgs.nixlore.dev>
In-Reply-To: <348709@nixpkgs.nixlore.dev>
References: <348709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348709#issuecomment-2417537039
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348709-to-release-24.05 origin/release-24.05
cd .worktree/backport-348709-to-release-24.05
git switch --create backport-348709-to-release-24.05
git cherry-pick -x d5ac04f76857eabb2995775256afb3930fe514b2 8b63f805d377aa0cd83c9295f3ab5165232b3bf1
```
