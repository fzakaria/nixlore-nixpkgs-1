From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpressPackages: update and add embed-extended
Date: Tue, 07 Nov 2023 20:21:21 +0000
Message-ID: <266071.c1799931931@nixpkgs.nixlore.dev>
In-Reply-To: <266071@nixpkgs.nixlore.dev>
References: <266071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266071#issuecomment-1799931931
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-266071-to-release-23.05 origin/release-23.05
cd .worktree/backport-266071-to-release-23.05
git checkout -b backport-266071-to-release-23.05
ancref=$(git merge-base b3ba49f85443cb2b6cd38353c1a66a2cd0ec5990 88c0951acaf9b61c31b2f1631e3434613b6ed42b)
git cherry-pick -x $ancref..88c0951acaf9b61c31b2f1631e3434613b6ed42b
```
