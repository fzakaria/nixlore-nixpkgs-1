From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: 2023.42 -> 2023.44
Date: Mon, 13 Nov 2023 13:12:05 +0000
Message-ID: <265874.c1808140517@nixpkgs.nixlore.dev>
In-Reply-To: <265874@nixpkgs.nixlore.dev>
References: <265874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265874#issuecomment-1808140517
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-265874-to-release-23.05 origin/release-23.05
cd .worktree/backport-265874-to-release-23.05
git switch --create backport-265874-to-release-23.05
git cherry-pick -x 3f269391c51a180210918994d8e92cb954671273 b2616f0e67917fea16cec019c82120d6b03d3515 9b7de1e6423738985d92b69742a421fd370c2304
```
