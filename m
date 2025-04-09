From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archipelago: 0.6.0 -> 0.6.1
Date: Wed, 09 Apr 2025 14:06:52 +0000
Message-ID: <397231.c2789862670@nixpkgs.nixlore.dev>
In-Reply-To: <397231@nixpkgs.nixlore.dev>
References: <397231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397231#issuecomment-2789862670
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397231-to-release-24.11 origin/release-24.11
cd .worktree/backport-397231-to-release-24.11
git switch --create backport-397231-to-release-24.11
git cherry-pick -x f43947e2006a39d78e4c496b03ba36f4415651c8
```
