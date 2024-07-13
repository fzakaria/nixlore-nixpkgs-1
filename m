From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: apply patch for CVE-2024-3596
Date: Sat, 13 Jul 2024 10:28:33 +0000
Message-ID: <325962.c2226849493@nixpkgs.nixlore.dev>
In-Reply-To: <325962@nixpkgs.nixlore.dev>
References: <325962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325962#issuecomment-2226849493
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325962-to-release-24.05 origin/release-24.05
cd .worktree/backport-325962-to-release-24.05
git switch --create backport-325962-to-release-24.05
git cherry-pick -x 3dcc9a33717adb2e334df7e4070802814fbc4a23
```
