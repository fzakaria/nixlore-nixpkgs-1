From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/amdgpu: add overdrive and ppfeaturemask option
Date: Fri, 30 May 2025 09:22:34 +0000
Message-ID: <411155.c2921763776@nixpkgs.nixlore.dev>
In-Reply-To: <411155@nixpkgs.nixlore.dev>
References: <411155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411155#issuecomment-2921763776
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411155-to-release-25.05 origin/release-25.05
cd .worktree/backport-411155-to-release-25.05
git switch --create backport-411155-to-release-25.05
git cherry-pick -x c9f192da9242f66cd9314b90632682d0326afa93
```
