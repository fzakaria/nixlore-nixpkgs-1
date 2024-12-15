From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ente-auth: 4.0.2 -> 4.1.6
Date: Sun, 15 Dec 2024 16:56:23 +0000
Message-ID: <357503.c2543948090@nixpkgs.nixlore.dev>
In-Reply-To: <357503@nixpkgs.nixlore.dev>
References: <357503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357503#issuecomment-2543948090
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357503-to-release-24.11 origin/release-24.11
cd .worktree/backport-357503-to-release-24.11
git switch --create backport-357503-to-release-24.11
git cherry-pick -x 81228dbad1250bcee4ac750391e6c0250c1e13ea b4ce4c48b3b6e6f760620b6f38c72ba842bb5609 70a9b03ccbe7b4d1c117e43e13a57d748d493041 6afcee95735c77f3fe99e4c013abfbc5c859aa8e
```
