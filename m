From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.40.0 -> 6.42.0
Date: Sun, 17 Dec 2023 11:47:49 +0000
Message-ID: <274426.c1859148205@nixpkgs.nixlore.dev>
In-Reply-To: <274426@nixpkgs.nixlore.dev>
References: <274426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274426#issuecomment-1859148205
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-274426-to-release-23.11 origin/release-23.11
cd .worktree/backport-274426-to-release-23.11
git switch --create backport-274426-to-release-23.11
git cherry-pick -x 8347def627f8a5a7405adf9f477f7092c62ac356
```
