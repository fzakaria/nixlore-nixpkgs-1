From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20240610 -> 20240709
Date: Tue, 09 Jul 2024 14:39:26 +0000
Message-ID: <325816.c2217911165@nixpkgs.nixlore.dev>
In-Reply-To: <325816@nixpkgs.nixlore.dev>
References: <325816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325816#issuecomment-2217911165
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325816-to-release-24.05 origin/release-24.05
cd .worktree/backport-325816-to-release-24.05
git switch --create backport-325816-to-release-24.05
git cherry-pick -x 630eb4460b9074ecca6e2fa9bdbc554ca4929173
```
