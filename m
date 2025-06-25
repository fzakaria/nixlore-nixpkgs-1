From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencv: remove CUDA toolkit
Date: Wed, 25 Jun 2025 22:12:49 +0000
Message-ID: <419716.c3006392884@nixpkgs.nixlore.dev>
In-Reply-To: <419716@nixpkgs.nixlore.dev>
References: <419716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419716#issuecomment-3006392884
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419716-to-release-25.05 origin/release-25.05
cd .worktree/backport-419716-to-release-25.05
git switch --create backport-419716-to-release-25.05
git cherry-pick -x 8b38ae2466016293517461e1fc5a4d78a7943a00 a2430016224843b7a1890c31f3b5333ed121a0ff e260660977ccb58c954ab4faca5eda8360c24ef3 4c5f4394a9da37f060cf8b46121af0f2dae46061 23cb263c38ac576f1abeebff3fa9f0fd17a58892 5859ccdca36c7036b73b5551857a53a7b91b163b 7c4cbeea8ee659bb40035052b26f94cbc71c2a44 30dc713a31492c0435e855845cda294db5669ae9
```
