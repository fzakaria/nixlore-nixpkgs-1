From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php82Extensions.soap: fix tests
Date: Tue, 03 Sep 2024 13:03:57 +0000
Message-ID: <339227.c2326474183@nixpkgs.nixlore.dev>
In-Reply-To: <339227@nixpkgs.nixlore.dev>
References: <339227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339227#issuecomment-2326474183
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339227-to-release-24.05 origin/release-24.05
cd .worktree/backport-339227-to-release-24.05
git switch --create backport-339227-to-release-24.05
git cherry-pick -x bc9dacde24956f300faaa7a7cecc57ff4ff0cb77
```
