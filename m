From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_31: 1.31.2+k3s1 -> 1.31.4+k3s1
Date: Sun, 22 Dec 2024 23:44:32 +0000
Message-ID: <365873.c2558659779@nixpkgs.nixlore.dev>
In-Reply-To: <365873@nixpkgs.nixlore.dev>
References: <365873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365873#issuecomment-2558659779
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365873-to-release-24.11 origin/release-24.11
cd .worktree/backport-365873-to-release-24.11
git switch --create backport-365873-to-release-24.11
git cherry-pick -x 16be5207b9326b3c3278a101fd57fa8f6d9a0563
```
