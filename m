From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.django_5: 5.1.5 -> 5.1.6
Date: Fri, 07 Feb 2025 03:05:33 +0000
Message-ID: <379941.c2641825667@nixpkgs.nixlore.dev>
In-Reply-To: <379941@nixpkgs.nixlore.dev>
References: <379941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379941#issuecomment-2641825667
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379941-to-release-24.11 origin/release-24.11
cd .worktree/backport-379941-to-release-24.11
git switch --create backport-379941-to-release-24.11
git cherry-pick -x f4b8bda0bf21e9125ad853bf975a5c73f948fd74 c2be67e21802596a4b3af8857591204dd1485c0b
```
