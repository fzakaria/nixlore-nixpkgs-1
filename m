From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php84Extensions.blackfire: available on linux system
Date: Mon, 12 May 2025 13:42:51 +0000
Message-ID: <399748.c2872633348@nixpkgs.nixlore.dev>
In-Reply-To: <399748@nixpkgs.nixlore.dev>
References: <399748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399748#issuecomment-2872633348
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399748-to-release-24.11 origin/release-24.11
cd .worktree/backport-399748-to-release-24.11
git switch --create backport-399748-to-release-24.11
git cherry-pick -x 29b535c2fc17b76df663ac3dbaf22325e8d1425a
```
