From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guix: backport build user takeover commits
Date: Mon, 28 Oct 2024 14:32:28 +0000
Message-ID: <351655.c2441760426@nixpkgs.nixlore.dev>
In-Reply-To: <351655@nixpkgs.nixlore.dev>
References: <351655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351655#issuecomment-2441760426
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-351655-to-release-24.05 origin/release-24.05
cd .worktree/backport-351655-to-release-24.05
git switch --create backport-351655-to-release-24.05
git cherry-pick -x 42fee36c0bf90750d21c966dd1ed16a6c09343f6 633a3b8f191360638702597c4d4193c85a3be678
```
