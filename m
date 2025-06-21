From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linux kernel hardened updates for 2025-06-20
Date: Sat, 21 Jun 2025 05:54:05 +0000
Message-ID: <418483.c2993353527@nixpkgs.nixlore.dev>
In-Reply-To: <418483@nixpkgs.nixlore.dev>
References: <418483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418483#issuecomment-2993353527
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-418483-to-release-24.11 origin/release-24.11
cd .worktree/backport-418483-to-release-24.11
git switch --create backport-418483-to-release-24.11
git cherry-pick -x 89192423b4b954fcaf5fe36b2a605cabec57846b df5e52b738f2ec9d7b35a4703ae219a58d9ac690 f0d18ebb969c0f7fcc3c972562eccf38426b244b 2d4890b53e5a505ea5fea10fa400cfcaf8f1e462 e65abef29c98e9e9020f43e6013c18350ce8390f 1129db78d66354e8138e54cba3c6ad5292cff3cc e2406c53f0ae3b40df3c0255b9b826535a0ccfc0
```
