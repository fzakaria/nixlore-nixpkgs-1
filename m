From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vintagestory: 1.20.11 -> 1.20.12, improve perf, add dtomvan as maintainer
Date: Mon, 30 Jun 2025 17:24:53 +0000
Message-ID: <414847.c3020101048@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847#issuecomment-3020101048
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-414847-to-release-25.05 origin/release-25.05
cd .worktree/backport-414847-to-release-25.05
git switch --create backport-414847-to-release-25.05
git cherry-pick -x f34a492c5f9bf3bf155c1d4c5de450dc897c4358 36bfba5d65cc1aa744de16a0a1439deffdc9e65d 33bf00aae908125ca133bdd7c1737227b03deb45 1a07a1cd92afe76a59e2e98f7c8b5c85ecb11c87 82542aa6ba475baa738275b74c22084d151c7c3a b01cce1e2740dd316950e4d6b0841815edd088b8 0586368e18d2ff9f9496f821dcf578bd4f06a237 c09adca78b0af13a343263d577b54e0525a4c07f 63cc2e2a3638c907e14418eb536c8a4d51caec0c
```
