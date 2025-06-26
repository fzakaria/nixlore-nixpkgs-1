From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: sync nginx config with upstream
Date: Thu, 26 Jun 2025 11:16:02 +0000
Message-ID: <420017.c3008122066@nixpkgs.nixlore.dev>
In-Reply-To: <420017@nixpkgs.nixlore.dev>
References: <420017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420017#issuecomment-3008122066
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420017-to-release-25.05 origin/release-25.05
cd .worktree/backport-420017-to-release-25.05
git switch --create backport-420017-to-release-25.05
git cherry-pick -x 0c7a8d5255c2724f0c6076832fd2766ebd5125c1
```
