From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendir: 0.41.0 -> 0.41.1
Date: Wed, 04 Sep 2024 11:47:37 +0000
Message-ID: <339333.c2328741166@nixpkgs.nixlore.dev>
In-Reply-To: <339333@nixpkgs.nixlore.dev>
References: <339333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339333#issuecomment-2328741166
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339333-to-release-24.05 origin/release-24.05
cd .worktree/backport-339333-to-release-24.05
git switch --create backport-339333-to-release-24.05
git cherry-pick -x 7190244d338e26ff29565609c92604b280dcf4f6
```
