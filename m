From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.2.4-libwebp -> 3.2.5
Date: Sun, 22 Oct 2023 17:25:07 +0000
Message-ID: <262695.c1774151266@nixpkgs.nixlore.dev>
In-Reply-To: <262695@nixpkgs.nixlore.dev>
References: <262695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262695#issuecomment-1774151266
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-262695-to-release-23.05 origin/release-23.05
cd .worktree/backport-262695-to-release-23.05
git checkout -b backport-262695-to-release-23.05
ancref=$(git merge-base 23203f8e124b243a7de38cb39e744a1dc0cb0cd8 9fe7aa606b0991d7d613a87bf78754163f062317)
git cherry-pick -x $ancref..9fe7aa606b0991d7d613a87bf78754163f062317
```
