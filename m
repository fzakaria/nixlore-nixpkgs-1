From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Wed, 26 Mar 2025 17:32:43 +0000
Message-ID: <365493.c2755195760@nixpkgs.nixlore.dev>
In-Reply-To: <365493@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#issuecomment-2755195760
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365493-to-release-24.11 origin/release-24.11
cd .worktree/backport-365493-to-release-24.11
git switch --create backport-365493-to-release-24.11
git cherry-pick -x 3366b27e594b5172246500565063dfa5b4f8f6fd
```
