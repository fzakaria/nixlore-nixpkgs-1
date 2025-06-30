From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Mon, 30 Jun 2025 08:27:28 +0000
Message-ID: <420974.c3018256504@nixpkgs.nixlore.dev>
In-Reply-To: <420974@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#issuecomment-3018256504
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-420974-to-release-24.11 origin/release-24.11
cd .worktree/backport-420974-to-release-24.11
git switch --create backport-420974-to-release-24.11
git cherry-pick -x 1063473001bb85bf3af2fe21f3a76011ea8c558b a61841a597730a4ec18be3f87a257a3989e629dd
```
