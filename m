From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains-jdk: 17.0.11 -> 21.0.3
Date: Sat, 15 Jun 2024 08:48:00 +0000
Message-ID: <318036.c2169217758@nixpkgs.nixlore.dev>
In-Reply-To: <318036@nixpkgs.nixlore.dev>
References: <318036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318036#issuecomment-2169217758
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-318036-to-release-24.05 origin/release-24.05
cd .worktree/backport-318036-to-release-24.05
git switch --create backport-318036-to-release-24.05
git cherry-pick -x 4a89ffc4e398ba16bf48d77f96c412c36a97797f ed2c6b5327a7f8910d177dce7f6a1057b5a12eac abbd01ae5c1641c7ccc735344b1c6f2cad534bff 807913cea738695729f0bcdd5809acf23267fdf1
```
