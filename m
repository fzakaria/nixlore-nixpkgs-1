From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: caralice -> magistau
Date: Wed, 09 Apr 2025 02:22:00 +0000
Message-ID: <397245.c2788121848@nixpkgs.nixlore.dev>
In-Reply-To: <397245@nixpkgs.nixlore.dev>
References: <397245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397245#issuecomment-2788121848
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397245-to-release-24.11 origin/release-24.11
cd .worktree/backport-397245-to-release-24.11
git switch --create backport-397245-to-release-24.11
git cherry-pick -x 34a88239ca1b4e78bc72e56d4decbbcfced8dacb
```
