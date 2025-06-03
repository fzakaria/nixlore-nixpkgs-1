From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins.dprint-plugin-typescript: 0.95.4 -> 0.95.5
Date: Tue, 03 Jun 2025 03:06:10 +0000
Message-ID: <413316.c2933219030@nixpkgs.nixlore.dev>
In-Reply-To: <413316@nixpkgs.nixlore.dev>
References: <413316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413316#issuecomment-2933219030
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-413316-to-release-25.05 origin/release-25.05
cd .worktree/backport-413316-to-release-25.05
git switch --create backport-413316-to-release-25.05
git cherry-pick -x f8ce8eb61e388566a439519ff7c2f159f01cbdbe
```
