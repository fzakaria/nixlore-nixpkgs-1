From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.81.0 -> 1.81.2
Date: Wed, 21 Aug 2024 19:02:48 +0000
Message-ID: <336079.c2302779774@nixpkgs.nixlore.dev>
In-Reply-To: <336079@nixpkgs.nixlore.dev>
References: <336079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336079#issuecomment-2302779774
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336079-to-release-24.05 origin/release-24.05
cd .worktree/backport-336079-to-release-24.05
git switch --create backport-336079-to-release-24.05
git cherry-pick -x 1e361a53fe3635760c674ebe3d87e99d427617ee
```
