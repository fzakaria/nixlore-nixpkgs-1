From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beekeeper-studio: fix aarch64-linux hash
Date: Thu, 30 May 2024 08:09:47 +0000
Message-ID: <315724.c2138942266@nixpkgs.nixlore.dev>
In-Reply-To: <315724@nixpkgs.nixlore.dev>
References: <315724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315724#issuecomment-2138942266
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315724-to-release-24.05 origin/release-24.05
cd .worktree/backport-315724-to-release-24.05
git switch --create backport-315724-to-release-24.05
git cherry-pick -x 0d08a8c41df19b0e232750df7e69b4f781d841ad
```
