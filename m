From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-policy-agent: skip tests that require network, enable __darwinAllowLocalNetworking
Date: Fri, 18 Apr 2025 19:54:23 +0000
Message-ID: <394921.c2816104409@nixpkgs.nixlore.dev>
In-Reply-To: <394921@nixpkgs.nixlore.dev>
References: <394921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394921#issuecomment-2816104409
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394921-to-release-24.11 origin/release-24.11
cd .worktree/backport-394921-to-release-24.11
git switch --create backport-394921-to-release-24.11
git cherry-pick -x 982ec514ae046b36d6be259e95a2816bd47873cb dadb234094761065149f148dab69ee82357978e6 3baf3c4c6a519679ee266b4496ac4e2e1819e296
```
