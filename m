From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: copy `shared/` directory into ODIN_ROOT
Date: Wed, 10 Jul 2024 08:52:23 +0000
Message-ID: <325877.c2219935650@nixpkgs.nixlore.dev>
In-Reply-To: <325877@nixpkgs.nixlore.dev>
References: <325877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325877#issuecomment-2219935650
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325877-to-release-24.05 origin/release-24.05
cd .worktree/backport-325877-to-release-24.05
git switch --create backport-325877-to-release-24.05
git cherry-pick -x 9ce24ad5fd5b6b483cc2910f6f0bed3277635346
```
