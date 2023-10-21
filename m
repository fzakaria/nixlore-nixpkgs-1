From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: 23.4.2 -> 23.10.1
Date: Sat, 21 Oct 2023 16:38:29 +0000
Message-ID: <262508.c1773852796@nixpkgs.nixlore.dev>
In-Reply-To: <262508@nixpkgs.nixlore.dev>
References: <262508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262508#issuecomment-1773852796
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-262508-to-release-23.05 origin/release-23.05
cd .worktree/backport-262508-to-release-23.05
git checkout -b backport-262508-to-release-23.05
ancref=$(git merge-base cd6dcea8068eb6fb656df676fc7577b9b07ec8d3 77f3a6deb2c6fc4044218340cf3bcf41c48f8270)
git cherry-pick -x $ancref..77f3a6deb2c6fc4044218340cf3bcf41c48f8270
```
