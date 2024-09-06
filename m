From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_24: 2.24.4 -> 2.24.5
Date: Fri, 06 Sep 2024 07:31:40 +0000
Message-ID: <339843.c2333428562@nixpkgs.nixlore.dev>
In-Reply-To: <339843@nixpkgs.nixlore.dev>
References: <339843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339843#issuecomment-2333428562
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339843-to-release-24.05 origin/release-24.05
cd .worktree/backport-339843-to-release-24.05
git switch --create backport-339843-to-release-24.05
git cherry-pick -x 06587a2e691aed442d4383a06838af883d7ee021
```
