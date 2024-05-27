From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages: move patches to proper folders
Date: Mon, 27 May 2024 19:27:00 +0000
Message-ID: <287092.c2133966456@nixpkgs.nixlore.dev>
In-Reply-To: <287092@nixpkgs.nixlore.dev>
References: <287092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287092#issuecomment-2133966456
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-287092-to-release-23.11 origin/release-23.11
cd .worktree/backport-287092-to-release-23.11
git switch --create backport-287092-to-release-23.11
git cherry-pick -x da4d52ff2be524936b148da36337151d4e9dd597 d11c8f2e1fc407edaf5a6c5de4ada0d9ef9f7ce3 ad8cf6f36e5ff26ab98f9b7c7f6cf5c5ea490299 83314bab2000dabc77e20edeb12dd8c330080f98 9fb56ed2448a911044b71256c9447e2a3e717a88
```
