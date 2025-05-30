From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gclient2nix: distinguish between revs and tags
Date: Fri, 30 May 2025 15:50:39 +0000
Message-ID: <407008.c2922755660@nixpkgs.nixlore.dev>
In-Reply-To: <407008@nixpkgs.nixlore.dev>
References: <407008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407008#issuecomment-2922755660
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407008-to-release-24.11 origin/release-24.11
cd .worktree/backport-407008-to-release-24.11
git switch --create backport-407008-to-release-24.11
git cherry-pick -x cb8484366bb810b6de0818841bc9cabd5c67ef43 65540e5447fd7837cb403dacf26f40ef7b57683f 149c9187c0ae2710a9584944cc9a42b3016aea0e
```
