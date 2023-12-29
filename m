From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Kernel updates for 2023-12-13
Date: Fri, 29 Dec 2023 16:20:18 +0000
Message-ID: <274030.c1872199210@nixpkgs.nixlore.dev>
In-Reply-To: <274030@nixpkgs.nixlore.dev>
References: <274030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274030#issuecomment-1872199210
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-274030-to-release-23.11 origin/release-23.11
cd .worktree/backport-274030-to-release-23.11
git switch --create backport-274030-to-release-23.11
git cherry-pick -x 602ee5e46b5ae0ae0e378516312e2ad0c555036b 48db7f4f3ac4587ddfb7133685520e080bf3a574 73c7d33cd7648cb93d83e0aed4d2fd76d000e3a6 7c96a35dd560d6b2e153e43a2563059085589d89 7466e84ce440e29740ea6cf0f7b9860251bf565c ca6a5f32177ce5ae42649229abbd33cb526d0985 7d59ce041b467d6d59b332f4cc71c5b3a7035ea4 e67e8f48a87cef80eafe84c6bfc8e2b8100f84fa 1ee3fe27f20bf80311231b5f6e5df3cb2caa2e49 56931ddc416b3d365f5bd6bd5c9bc894fe0480f5 5b5eb633b351f55222120529664c0f3e67067022 73a860b056a608dfb1a21ff63120b04a90ae7267 b9d37f2d15c067d16bf73366804d274c27e4be78 c005c106cc54949af27fde77ac7e78f15714d7eb
```
