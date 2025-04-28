From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox: 137.0.2 -> 138.0; 128.9.0esr -> 128.10.0esr
Date: Mon, 28 Apr 2025 22:00:39 +0000
Message-ID: <402564.c2836828785@nixpkgs.nixlore.dev>
In-Reply-To: <402564@nixpkgs.nixlore.dev>
References: <402564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402564#issuecomment-2836828785
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-402564-to-release-24.11 origin/release-24.11
cd .worktree/backport-402564-to-release-24.11
git switch --create backport-402564-to-release-24.11
git cherry-pick -x 93508aa7d1dcbc7464935914b8b7804ba44d5a14 629938b0990867914d5fdb1a6f33dcb993bba76b 54c2b5bebe55489ef94522ebc40451020ed64694 04b55fb6cd5161a49bb0d3ea261a07929c747bb2
```
