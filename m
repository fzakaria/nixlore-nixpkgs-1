From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: support all openal binary backends
Date: Mon, 12 Aug 2024 13:23:21 +0000
Message-ID: <330394.c2283984221@nixpkgs.nixlore.dev>
In-Reply-To: <330394@nixpkgs.nixlore.dev>
References: <330394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330394#issuecomment-2283984221
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-330394-to-release-24.05 origin/release-24.05
cd .worktree/backport-330394-to-release-24.05
git switch --create backport-330394-to-release-24.05
git cherry-pick -x ae25abbadfa8f2958624f7e226fdc4f44034eba6
```
