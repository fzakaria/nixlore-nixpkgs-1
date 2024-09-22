From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: 4.4.4 -> 4.4.5
Date: Sun, 22 Sep 2024 17:29:55 +0000
Message-ID: <331353.c2366883960@nixpkgs.nixlore.dev>
In-Reply-To: <331353@nixpkgs.nixlore.dev>
References: <331353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331353#issuecomment-2366883960
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-331353-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-331353-to-staging-24.05
git switch --create backport-331353-to-staging-24.05
git cherry-pick -x e53cf6ca74e8faaa5081137eb367cda363444c07
```
