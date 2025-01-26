From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sops: 3.9.3 -> 3.9.4 and refactor
Date: Sun, 26 Jan 2025 14:40:07 +0000
Message-ID: <376788.c2614452117@nixpkgs.nixlore.dev>
In-Reply-To: <376788@nixpkgs.nixlore.dev>
References: <376788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376788#issuecomment-2614452117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-376788-to-release-24.11 origin/release-24.11
cd .worktree/backport-376788-to-release-24.11
git switch --create backport-376788-to-release-24.11
git cherry-pick -x bfbf28672229474f52aa1fa79a469d26f681833c 363fc9dde870d7394fd87167149c78aefa61e725
```
