From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] az-pim-cli: fix version command, don't use emulator for shell completions
Date: Tue, 10 Jun 2025 22:19:19 +0000
Message-ID: <414070.c2960709311@nixpkgs.nixlore.dev>
In-Reply-To: <414070@nixpkgs.nixlore.dev>
References: <414070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414070#issuecomment-2960709311
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414070-to-release-25.05 origin/release-25.05
cd .worktree/backport-414070-to-release-25.05
git switch --create backport-414070-to-release-25.05
git cherry-pick -x c0ac87829fad6751473b57db4162b865e710fc13 a0b8a9def87d8196ca45320b6974d65ce0f40ad8
```
