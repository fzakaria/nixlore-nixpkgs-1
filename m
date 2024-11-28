From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.81.0 -> 0.81.1
Date: Thu, 28 Nov 2024 08:12:28 +0000
Message-ID: <359203.c2505496362@nixpkgs.nixlore.dev>
In-Reply-To: <359203@nixpkgs.nixlore.dev>
References: <359203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359203#issuecomment-2505496362
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-359203-to-release-24.05 origin/release-24.05
cd .worktree/backport-359203-to-release-24.05
git switch --create backport-359203-to-release-24.05
git cherry-pick -x a944e46c81d59aaed8fe53a3c683aa0863f23e4d
```
