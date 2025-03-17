From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: fix hardening for custom dataDir
Date: Mon, 17 Mar 2025 16:20:00 +0000
Message-ID: <390609.c2730117573@nixpkgs.nixlore.dev>
In-Reply-To: <390609@nixpkgs.nixlore.dev>
References: <390609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390609#issuecomment-2730117573
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390609-to-release-24.11 origin/release-24.11
cd .worktree/backport-390609-to-release-24.11
git switch --create backport-390609-to-release-24.11
git cherry-pick -x 87d919573378a0145a28ae4075e12dad9385d263
```
