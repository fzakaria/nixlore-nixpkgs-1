From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-search-documents: 14.0.0 -> 11.5.2
Date: Thu, 29 May 2025 17:35:36 +0000
Message-ID: <410946.c2920104065@nixpkgs.nixlore.dev>
In-Reply-To: <410946@nixpkgs.nixlore.dev>
References: <410946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410946#issuecomment-2920104065
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410946-to-release-25.05 origin/release-25.05
cd .worktree/backport-410946-to-release-25.05
git switch --create backport-410946-to-release-25.05
git cherry-pick -x e45d7a752c47bfe31595edf3b01f7789b4607e06
```
