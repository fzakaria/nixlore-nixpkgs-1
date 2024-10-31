From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] floorp: 11.19.1 -> 11.20.0
Date: Thu, 31 Oct 2024 11:31:45 +0000
Message-ID: <352159.c2449634312@nixpkgs.nixlore.dev>
In-Reply-To: <352159@nixpkgs.nixlore.dev>
References: <352159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352159#issuecomment-2449634312
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352159-to-release-24.05 origin/release-24.05
cd .worktree/backport-352159-to-release-24.05
git switch --create backport-352159-to-release-24.05
git cherry-pick -x e0f05b29da4764fb7ddee12bd58dac4702fbbe63
```
