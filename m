From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron{,-bin,-chromedriver}: 35 -> 37
Date: Tue, 23 Sep 2025 09:16:33 +0000
Message-ID: <422425.c3323093147@nixpkgs.nixlore.dev>
In-Reply-To: <422425@nixpkgs.nixlore.dev>
References: <422425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422425#issuecomment-3323093147
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422425-to-release-25.05 origin/release-25.05
cd .worktree/backport-422425-to-release-25.05
git switch --create backport-422425-to-release-25.05
git cherry-pick -x 35a30439d4f8066321e668f3e4ba5a6a6092b458 0a243bd7a3495f5b605eb299597eda7f84648abd 2a7784da9782c91aab0049d0f38130d448df0df3 39bb74e8e19ac19f16fbcf99d91418ca886cde90
```
