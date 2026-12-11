From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: 9.14.1 -> 9.14.2
Date: Fri, 11 Dec 2026 16:54:22 +0000
Message-ID: <600892.c7627878542@nixpkgs.nixlore.dev>
In-Reply-To: <600892@nixpkgs.nixlore.dev>
References: <600892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600892#issuecomment-7627878542
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-600892-to-release-26.11 origin/release-26.11
cd .worktree/backport-600892-to-release-26.11
git switch --create backport-600892-to-release-26.11
git cherry-pick -x 7a1556c00f0cec4942911b7c8e6f442ce7790db6 2e67b8ef3dfed51cc0d7c61bc3c07f162aa018cc
```
