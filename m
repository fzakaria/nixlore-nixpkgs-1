From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.2.5 -> 26.3.1
Date: Fri, 10 Oct 2025 20:15:34 +0000
Message-ID: <423822.c3392194420@nixpkgs.nixlore.dev>
In-Reply-To: <423822@nixpkgs.nixlore.dev>
References: <423822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423822#issuecomment-3392194420
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-423822-to-release-25.05 origin/release-25.05
cd .worktree/backport-423822-to-release-25.05
git switch --create backport-423822-to-release-25.05
git cherry-pick -x c3d25e49019df195eeb3fc6a62c6fe0b9dfbf4bd
```
