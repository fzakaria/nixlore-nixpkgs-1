From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deny: 0.16.2 -> 0.16.3
Date: Mon, 09 Dec 2024 14:03:40 +0000
Message-ID: <363484.c2528052819@nixpkgs.nixlore.dev>
In-Reply-To: <363484@nixpkgs.nixlore.dev>
References: <363484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363484#issuecomment-2528052819
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-363484-to-release-24.11 origin/release-24.11
cd .worktree/backport-363484-to-release-24.11
git switch --create backport-363484-to-release-24.11
git cherry-pick -x b644a1b90a3867383fe2cef8f184508a7cc64644
```
