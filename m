From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium,chromedriver: 120.0.6099.71/109 -> 120.0.6099.109/129
Date: Fri, 22 Dec 2023 13:23:27 +0000
Message-ID: <275940.c1867684751@nixpkgs.nixlore.dev>
In-Reply-To: <275940@nixpkgs.nixlore.dev>
References: <275940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275940#issuecomment-1867684751
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-275940-to-release-23.05 origin/release-23.05
cd .worktree/backport-275940-to-release-23.05
git switch --create backport-275940-to-release-23.05
git cherry-pick -x f96d36a28db7d6ba9549a45d0af3407b55dd5547 027ec17c01327a7db9ef1d4946f9294cf22b9c50 8d36d9384e1572902d4da64f01ad5fa5164a6dfb
```
