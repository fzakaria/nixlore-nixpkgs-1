From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] versionCheckHook: add `versionCheckDontIgnoreEnvironment` parameter
Date: Mon, 12 May 2025 06:59:55 +0000
Message-ID: <403971.c2871113446@nixpkgs.nixlore.dev>
In-Reply-To: <403971@nixpkgs.nixlore.dev>
References: <403971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403971#issuecomment-2871113446
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-403971-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-403971-to-staging-24.11
git switch --create backport-403971-to-staging-24.11
git cherry-pick -x a4b5a2ce4a5c6b88cabe1b2d444a5b06d4664ebb d28271d7ef04ec3caad2e9a244c2eb06ea48bd7a c3b3bec2cba1df1180b1d5e6a9197683881ce668
```
