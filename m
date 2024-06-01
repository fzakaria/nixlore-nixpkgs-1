From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 10.0.5 -> 10.0.7
Date: Sat, 01 Jun 2024 21:30:23 +0000
Message-ID: <316448.c2143596315@nixpkgs.nixlore.dev>
In-Reply-To: <316448@nixpkgs.nixlore.dev>
References: <316448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316448#issuecomment-2143596315
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-316448-to-release-24.05 origin/release-24.05
cd .worktree/backport-316448-to-release-24.05
git switch --create backport-316448-to-release-24.05
git cherry-pick -x 8b0a1274246211a9922ceb456326cfb0527a510e
```
