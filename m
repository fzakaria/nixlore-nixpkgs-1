From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks2: Fix CVE-2025-6019
Date: Wed, 18 Jun 2025 09:06:24 +0000
Message-ID: <417763.c2983332837@nixpkgs.nixlore.dev>
In-Reply-To: <417763@nixpkgs.nixlore.dev>
References: <417763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417763#issuecomment-2983332837
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-417763-to-release-24.11 origin/release-24.11
cd .worktree/backport-417763-to-release-24.11
git switch --create backport-417763-to-release-24.11
git cherry-pick -x a108aa854828a9fbf1cd706da2b87fc8c8e7d025 ce1de3051ede8300e51ad75893f899183b275bfa
```
