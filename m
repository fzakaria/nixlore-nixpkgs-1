From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixVersions: update to latest release
Date: Sun, 03 Nov 2024 06:36:26 +0000
Message-ID: <352834.c2453316276@nixpkgs.nixlore.dev>
In-Reply-To: <352834@nixpkgs.nixlore.dev>
References: <352834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352834#issuecomment-2453316276
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352834-to-release-24.05 origin/release-24.05
cd .worktree/backport-352834-to-release-24.05
git switch --create backport-352834-to-release-24.05
git cherry-pick -x 181dcac3b989492305934b2607532c72794d71bc 1b4d918680b2625619461fa4020b62cc1af71887 f99840d380a37545f46a60b57d0abbcac99267de 381a7120421c95970c7e66539fa19104814a46f5 107532d6644422916f9957d3a26354fc01b3fc8e c0b0c7f9591693291bb0f66a70632ec6c8384122 61788950c3f2291d51ceb031f329f5579ad3d0bb 76228da81c99ff7dafa2db854c9648db2b45b196 17c0b43ad5e3a1e7eb2c9af8814bd238a05e19e4
```
