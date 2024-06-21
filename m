From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Kernel updates for 2024-06-21
Date: Fri, 21 Jun 2024 15:36:02 +0000
Message-ID: <321534.c2182983096@nixpkgs.nixlore.dev>
In-Reply-To: <321534@nixpkgs.nixlore.dev>
References: <321534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321534#issuecomment-2182983096
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-321534-to-release-23.11 origin/release-23.11
cd .worktree/backport-321534-to-release-23.11
git switch --create backport-321534-to-release-23.11
git cherry-pick -x 5dcee0f6ab3eeb7a25fc35a9f3c92f1de09f5846 4a420e9272bfd23a7f02cd3330318c09dd8ab323 3b0d3ed27c32ea7273dbe86a7d9e3dc3a4e2011a 038b4962f38d0b5a4add0201dc6a37f23d8e1cde 9c3e3d6f27fc3ac3647d8a740aa56c1abe2b5034 4e4c6dfd94c0481f08d0c590a9620c044f4a81f3
```
