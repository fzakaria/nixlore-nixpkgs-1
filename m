From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: 7.17.16 -> 7.17.27
Date: Fri, 21 Mar 2025 18:21:37 +0000
Message-ID: <378515.c2744130708@nixpkgs.nixlore.dev>
In-Reply-To: <378515@nixpkgs.nixlore.dev>
References: <378515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378515#issuecomment-2744130708
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378515-to-release-24.11 origin/release-24.11
cd .worktree/backport-378515-to-release-24.11
git switch --create backport-378515-to-release-24.11
git cherry-pick -x 2ae4878af75c7d3c70e04af2908edfa87ffc28bc
```
