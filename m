From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.21.2831 -> 0.22.893
Date: Tue, 14 Jan 2025 09:08:48 +0000
Message-ID: <353606.c2589380647@nixpkgs.nixlore.dev>
In-Reply-To: <353606@nixpkgs.nixlore.dev>
References: <353606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353606#issuecomment-2589380647
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-353606-to-release-24.11 origin/release-24.11
cd .worktree/backport-353606-to-release-24.11
git switch --create backport-353606-to-release-24.11
git cherry-pick -x 5c4a7c7fa70f9f12a0f92f34191c1afb7615ba96
```
