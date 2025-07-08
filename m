From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeahwm: drop
Date: Tue, 08 Jul 2025 14:06:16 +0000
Message-ID: <416319.c3049114263@nixpkgs.nixlore.dev>
In-Reply-To: <416319@nixpkgs.nixlore.dev>
References: <416319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416319#issuecomment-3049114263
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416319-to-release-25.05 origin/release-25.05
cd .worktree/backport-416319-to-release-25.05
git switch --create backport-416319-to-release-25.05
git cherry-pick -x c822122883d43fb2013c7f201c8fe65e53dba0d0
```
