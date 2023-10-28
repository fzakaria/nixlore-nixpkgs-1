From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-linux: mark vulnerable to CVE-2023-5217
Date: Sat, 28 Oct 2023 12:36:22 +0000
Message-ID: <261404.c1783797549@nixpkgs.nixlore.dev>
In-Reply-To: <261404@nixpkgs.nixlore.dev>
References: <261404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261404#issuecomment-1783797549
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-261404-to-release-23.05 origin/release-23.05
cd .worktree/backport-261404-to-release-23.05
git checkout -b backport-261404-to-release-23.05
ancref=$(git merge-base 921c95e05dfa6c07e348ccd8e56336d1fff75394 bce2a4625923159ad3e6052d945d08eb6b9eb5cb)
git cherry-pick -x $ancref..bce2a4625923159ad3e6052d945d08eb6b9eb5cb
```
