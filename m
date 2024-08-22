From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: drop
Date: Thu, 22 Aug 2024 08:23:29 +0000
Message-ID: <323821.c2304071629@nixpkgs.nixlore.dev>
In-Reply-To: <323821@nixpkgs.nixlore.dev>
References: <323821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323821#issuecomment-2304071629
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-323821-to-release-24.05 origin/release-24.05
cd .worktree/backport-323821-to-release-24.05
git switch --create backport-323821-to-release-24.05
git cherry-pick -x 1eb0abaed0d8a5180473f0a25f0ed9e74309c840
```
