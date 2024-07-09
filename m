From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.jaconv: don't use nose
Date: Tue, 09 Jul 2024 19:39:18 +0000
Message-ID: <325847.c2218506119@nixpkgs.nixlore.dev>
In-Reply-To: <325847@nixpkgs.nixlore.dev>
References: <325847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325847#issuecomment-2218506119
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325847-to-release-24.05 origin/release-24.05
cd .worktree/backport-325847-to-release-24.05
git switch --create backport-325847-to-release-24.05
git cherry-pick -x c97a3ace23de27a80012cb95db5a55d29ae55fb0 195215f7e048f44b79e8b7dad33cf790dc019af1 75bc8aa03a38155457c72c6d80f8fcb9c25c9b4d
```
