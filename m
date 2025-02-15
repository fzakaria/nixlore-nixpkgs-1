From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: 2024.3.2 -> 2024.3.5
Date: Sat, 15 Feb 2025 14:42:18 +0000
Message-ID: <381402.c2660952630@nixpkgs.nixlore.dev>
In-Reply-To: <381402@nixpkgs.nixlore.dev>
References: <381402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381402#issuecomment-2660952630
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381402-to-release-24.11 origin/release-24.11
cd .worktree/backport-381402-to-release-24.11
git switch --create backport-381402-to-release-24.11
git cherry-pick -x 0173155bc5bcc5692f371d49d3a5365d496d8da0 5fb152a9d42a4f0d6e685b60363ea2326c910b36
```
