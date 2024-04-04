From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kernel updates for 2024-04-04
Date: Thu, 04 Apr 2024 20:41:09 +0000
Message-ID: <301617.c2038174839@nixpkgs.nixlore.dev>
In-Reply-To: <301617@nixpkgs.nixlore.dev>
References: <301617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301617#issuecomment-2038174839
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301617-to-release-23.11 origin/release-23.11
cd .worktree/backport-301617-to-release-23.11
git switch --create backport-301617-to-release-23.11
git cherry-pick -x 5677c590055060445d96f0a052160dc4f1d969ea 9dc0c88529f7bc79c609d42e8a0b9e91f27528a0 a3bd8b9e3873ee219f28e271fc869539254b8ede b71cc870b686f385679c85492c35458f6a6040b7
```
