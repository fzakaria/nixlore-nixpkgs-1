From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ca-certs-nss: 3.107 -> 3.108
Date: Wed, 05 Feb 2025 12:43:25 +0000
Message-ID: <379450.c2636701811@nixpkgs.nixlore.dev>
In-Reply-To: <379450@nixpkgs.nixlore.dev>
References: <379450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379450#issuecomment-2636701811
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379450-to-release-24.11 origin/release-24.11
cd .worktree/backport-379450-to-release-24.11
git switch --create backport-379450-to-release-24.11
git cherry-pick -x a180cd3bc40a18ba8125778e968b570a6b211a46
```
