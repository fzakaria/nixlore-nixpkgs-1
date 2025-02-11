From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-satellite: 0.5 -> 0.5.1
Date: Tue, 11 Feb 2025 18:36:49 +0000
Message-ID: <381100.c2651683415@nixpkgs.nixlore.dev>
In-Reply-To: <381100@nixpkgs.nixlore.dev>
References: <381100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381100#issuecomment-2651683415
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381100-to-release-24.11 origin/release-24.11
cd .worktree/backport-381100-to-release-24.11
git switch --create backport-381100-to-release-24.11
git cherry-pick -x 86673af28a29d77fd59790b566425ba86f644ba0
```
