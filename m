From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.1 -> 1.3.2
Date: Tue, 28 May 2024 19:45:06 +0000
Message-ID: <315423.c2135987540@nixpkgs.nixlore.dev>
In-Reply-To: <315423@nixpkgs.nixlore.dev>
References: <315423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315423#issuecomment-2135987540
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-315423-to-release-23.11 origin/release-23.11
cd .worktree/backport-315423-to-release-23.11
git switch --create backport-315423-to-release-23.11
git cherry-pick -x 315b8a0466244c43a901a41799622de7f42b7a85
```
