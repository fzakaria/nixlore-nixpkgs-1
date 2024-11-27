From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mopidy: restart the systemd service on failure
Date: Wed, 27 Nov 2024 19:24:57 +0000
Message-ID: <357250.c2504633488@nixpkgs.nixlore.dev>
In-Reply-To: <357250@nixpkgs.nixlore.dev>
References: <357250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357250#issuecomment-2504633488
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357250-to-release-24.11 origin/release-24.11
cd .worktree/backport-357250-to-release-24.11
git switch --create backport-357250-to-release-24.11
git cherry-pick -x 90dfafee359919d2574139ce4da1c896b45e5d4e
```
