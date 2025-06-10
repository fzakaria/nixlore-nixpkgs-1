From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Firefox: 139.0.1 -> 139.0.4
Date: Tue, 10 Jun 2025 22:36:47 +0000
Message-ID: <415574.c2960733198@nixpkgs.nixlore.dev>
In-Reply-To: <415574@nixpkgs.nixlore.dev>
References: <415574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415574#issuecomment-2960733198
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415574-to-release-24.11 origin/release-24.11
cd .worktree/backport-415574-to-release-24.11
git switch --create backport-415574-to-release-24.11
git cherry-pick -x 90e373b43015c4c871152f7b72bc7dc018116c61 87bd4bc4cb18b65494b13ceac357b2e91d216b74
```
