From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 19 Jan 2026 22:29:29 +0000
Message-ID: <423867.c3770312021@nixpkgs.nixlore.dev>
In-Reply-To: <423867@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#issuecomment-3770312021
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-423867-to-release-25.11 origin/release-25.11
cd .worktree/backport-423867-to-release-25.11
git switch --create backport-423867-to-release-25.11
git cherry-pick -x 3fd55724a0fcd5c93d5b703392c9315e34c09c49 d6f3fdc6d921a15ab93042ce784829963822a5f7 b0cb5d3e8f52c0ecfd6205d033309ca70c39bb68 23d92890e0d321445d0a2b8c0f91878ed1cc13ab f14353c14118659611bddf4d65b30b56b3d0be52
```
