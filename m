From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjfx11: drop
Date: Mon, 07 Oct 2024 20:49:49 +0000
Message-ID: <347149.c2397868437@nixpkgs.nixlore.dev>
In-Reply-To: <347149@nixpkgs.nixlore.dev>
References: <347149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347149#issuecomment-2397868437
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-347149-to-release-24.05 origin/release-24.05
cd .worktree/backport-347149-to-release-24.05
git switch --create backport-347149-to-release-24.05
git cherry-pick -x 9d3560b6eb2a8e23b78f80460d5f58d5f7b4f4a4 3ec78d411851ad1d2320e6c43c56595e752f0ba5 c979637f24641155d8d30511358e73483a3335c4
```
