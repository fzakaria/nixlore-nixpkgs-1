From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump/jetbrains 2024.3.1.1
Date: Thu, 09 Jan 2025 16:15:28 +0000
Message-ID: <366856.c2580697605@nixpkgs.nixlore.dev>
In-Reply-To: <366856@nixpkgs.nixlore.dev>
References: <366856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366856#issuecomment-2580697605
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366856-to-release-24.11 origin/release-24.11
cd .worktree/backport-366856-to-release-24.11
git switch --create backport-366856-to-release-24.11
git cherry-pick -x 89caef1ff41429e49c5eacdf79bdc4b5458429a5 0eb282214611ef0d93fe00735fb77a359b2d0502
```
