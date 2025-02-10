From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: Fix cross compilation
Date: Mon, 10 Feb 2025 11:53:44 +0000
Message-ID: <378297.c2647768004@nixpkgs.nixlore.dev>
In-Reply-To: <378297@nixpkgs.nixlore.dev>
References: <378297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378297#issuecomment-2647768004
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378297-to-release-24.11 origin/release-24.11
cd .worktree/backport-378297-to-release-24.11
git switch --create backport-378297-to-release-24.11
git cherry-pick -x e342803c2204bd5c7ca29bee30d53f26312565ac
```
