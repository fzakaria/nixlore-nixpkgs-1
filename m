From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud26: 26.0.7 -> 26.0.8, nextcloud27: 27.1.2 -> 27.1.3
Date: Mon, 30 Oct 2023 22:06:38 +0000
Message-ID: <263979.c1786120408@nixpkgs.nixlore.dev>
In-Reply-To: <263979@nixpkgs.nixlore.dev>
References: <263979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263979#issuecomment-1786120408
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-263979-to-release-23.05 origin/release-23.05
cd .worktree/backport-263979-to-release-23.05
git checkout -b backport-263979-to-release-23.05
ancref=$(git merge-base 72a0006e04a5c5ac9c7101a06695fc8da1f153d7 91239bc459a8a182305a43885f602183adafdba9)
git cherry-pick -x $ancref..91239bc459a8a182305a43885f602183adafdba9
```
