From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {citra,yuzuPackages}: remove package
Date: Tue, 05 Mar 2024 20:49:39 +0000
Message-ID: <293312.c1979612830@nixpkgs.nixlore.dev>
In-Reply-To: <293312@nixpkgs.nixlore.dev>
References: <293312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293312#issuecomment-1979612830
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-293312-to-release-23.11 origin/release-23.11
cd .worktree/backport-293312-to-release-23.11
git switch --create backport-293312-to-release-23.11
git cherry-pick -x ef72e8b3a9b9743544b3ca6bca9da5770e20f51f 9b90f685e58c1483cbdea6388069e1ed8f57edae
```
