From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud29: 29.0.9 -> 29.0.10, update apps
Date: Tue, 10 Dec 2024 14:55:53 +0000
Message-ID: <363232.c2531876180@nixpkgs.nixlore.dev>
In-Reply-To: <363232@nixpkgs.nixlore.dev>
References: <363232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363232#issuecomment-2531876180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-363232-to-release-24.05 origin/release-24.05
cd .worktree/backport-363232-to-release-24.05
git switch --create backport-363232-to-release-24.05
git cherry-pick -x 41dbe7bc6f4827e9d39c5320f0d17b1971f26980 56ee225e9f6028ea6a30a9e18c01b4af3f0d2cd5 cce2e76d65fc41dcefde4c6b310be4fddf593eb5 d6a5445e6d15e23dde9a9e377303de4d2079d74f
```
