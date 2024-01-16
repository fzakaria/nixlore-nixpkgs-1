From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Linux kernels 2024-01-15
Date: Tue, 16 Jan 2024 14:25:30 +0000
Message-ID: <281208.c1893853457@nixpkgs.nixlore.dev>
In-Reply-To: <281208@nixpkgs.nixlore.dev>
References: <281208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281208#issuecomment-1893853457
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281208-to-release-23.11 origin/release-23.11
cd .worktree/backport-281208-to-release-23.11
git switch --create backport-281208-to-release-23.11
git cherry-pick -x afb5d5101f9e1e0c4d760863bb8ac47696375b8b 2c8a85697b23869e464af65d597c2a4a1bba08c1 22743d0cd0d430ad6354d59b25bd8e69dd32d844 ab371d76e828d3b86210c5abb8fbdd9836a6366b cf30b378a99de4363a9fdf18f7346c89d76a4ac9 ceb98379334dfe6cc6473eb20bf73dce5f7d6dde
```
