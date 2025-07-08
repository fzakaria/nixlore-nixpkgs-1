From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: unbreak, switch to mirror; texinfo4: drop
Date: Tue, 08 Jul 2025 14:42:01 +0000
Message-ID: <415009.c3049243384@nixpkgs.nixlore.dev>
In-Reply-To: <415009@nixpkgs.nixlore.dev>
References: <415009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415009#issuecomment-3049243384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415009-to-release-25.05 origin/release-25.05
cd .worktree/backport-415009-to-release-25.05
git switch --create backport-415009-to-release-25.05
git cherry-pick -x 055b892a4fbb765e16cee86281e28f6f8e5cf3a3 a4ad6a26860de4e93cc67e3d106b059c4279057e
```
