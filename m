From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox 119.0, Firefox 115.4.0 ESR
Date: Tue, 24 Oct 2023 13:49:48 +0000
Message-ID: <262964.c1777248050@nixpkgs.nixlore.dev>
In-Reply-To: <262964@nixpkgs.nixlore.dev>
References: <262964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262964#issuecomment-1777248050
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-262964-to-release-23.05 origin/release-23.05
cd .worktree/backport-262964-to-release-23.05
git checkout -b backport-262964-to-release-23.05
ancref=$(git merge-base 7e304c414e33823558b9d033605f2c4470c77855 7ace862b960a63d146907833c10fa8d3b7816c9c)
git cherry-pick -x $ancref..7ace862b960a63d146907833c10fa8d3b7816c9c
```
