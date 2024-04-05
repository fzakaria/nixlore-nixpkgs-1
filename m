From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add jdk21 to wrapper
Date: Fri, 05 Apr 2024 04:33:56 +0000
Message-ID: <301284.c2038905203@nixpkgs.nixlore.dev>
In-Reply-To: <301284@nixpkgs.nixlore.dev>
References: <301284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301284#issuecomment-2038905203
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301284-to-release-23.11 origin/release-23.11
cd .worktree/backport-301284-to-release-23.11
git switch --create backport-301284-to-release-23.11
git cherry-pick -x 7cada6287875f119f70b1305fd44ff963c2b11b3
```
