From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: apply patches for CVE-2024-47175
Date: Sat, 28 Sep 2024 08:25:55 +0000
Message-ID: <344919.c2380565115@nixpkgs.nixlore.dev>
In-Reply-To: <344919@nixpkgs.nixlore.dev>
References: <344919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344919#issuecomment-2380565115
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-344919-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-344919-to-staging-24.05
git switch --create backport-344919-to-staging-24.05
git cherry-pick -x 053e3fe1f4b5602f05084dba63be651592069231
```
