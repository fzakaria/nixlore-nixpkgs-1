From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_2: 3.2.3 -> 3.2.4
Date: Tue, 30 Apr 2024 20:05:31 +0000
Message-ID: <306826.c2087006623@nixpkgs.nixlore.dev>
In-Reply-To: <306826@nixpkgs.nixlore.dev>
References: <306826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306826#issuecomment-2087006623
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-306826-to-release-23.11 origin/release-23.11
cd .worktree/backport-306826-to-release-23.11
git switch --create backport-306826-to-release-23.11
git cherry-pick -x 6663dbfa1b55f8773f2ae4147e14b1e872d723b2
```
