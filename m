From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdnf: 3.5.7 -> 3.5.8
Date: Wed, 17 Jul 2024 11:08:01 +0000
Message-ID: <327831.c2233043684@nixpkgs.nixlore.dev>
In-Reply-To: <327831@nixpkgs.nixlore.dev>
References: <327831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327831#issuecomment-2233043684
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327831-to-release-24.05 origin/release-24.05
cd .worktree/backport-327831-to-release-24.05
git switch --create backport-327831-to-release-24.05
git cherry-pick -x 24d0397f64d4cc3689094bf55fc5345b8d73be64
```
