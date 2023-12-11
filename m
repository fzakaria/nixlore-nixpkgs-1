From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: use cuda_nvcc only if cudaSupport
Date: Mon, 11 Dec 2023 16:27:56 +0000
Message-ID: <272964.c1850427196@nixpkgs.nixlore.dev>
In-Reply-To: <272964@nixpkgs.nixlore.dev>
References: <272964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272964#issuecomment-1850427196
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272964-to-release-23.11 origin/release-23.11
cd .worktree/backport-272964-to-release-23.11
git switch --create backport-272964-to-release-23.11
git cherry-pick -x 3b2e32b5117e3da6fa3de1c8b67f9bf6660095b7
```
