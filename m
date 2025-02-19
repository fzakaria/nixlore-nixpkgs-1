From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: 2.3.4 -> 2.4.2
Date: Wed, 19 Feb 2025 23:23:36 +0000
Message-ID: <381105.c2669988805@nixpkgs.nixlore.dev>
In-Reply-To: <381105@nixpkgs.nixlore.dev>
References: <381105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381105#issuecomment-2669988805
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381105-to-release-24.11 origin/release-24.11
cd .worktree/backport-381105-to-release-24.11
git switch --create backport-381105-to-release-24.11
git cherry-pick -x 3af42b67639f7ccd02cff924b5028a04d22b757f
```
