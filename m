From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.4.0 -> 0.4.1
Date: Mon, 28 Oct 2024 20:46:23 +0000
Message-ID: <351270.c2442595326@nixpkgs.nixlore.dev>
In-Reply-To: <351270@nixpkgs.nixlore.dev>
References: <351270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351270#issuecomment-2442595326
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351270-to-release-24.05 origin/release-24.05
cd .worktree/backport-351270-to-release-24.05
git switch --create backport-351270-to-release-24.05
git cherry-pick -x 233eca36f8d2a85ea91c8b015ec699f8e32dcb0f
```
