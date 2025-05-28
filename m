From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] nixos/mediagoblin: fix gmg argument parsing and media reprocessing
Date: Wed, 28 May 2025 14:22:39 +0000
Message-ID: <411747.c2916545568@nixpkgs.nixlore.dev>
In-Reply-To: <411747@nixpkgs.nixlore.dev>
References: <411747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411747#issuecomment-2916545568
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-411747-to-release-24.11 origin/release-24.11
cd .worktree/backport-411747-to-release-24.11
git switch --create backport-411747-to-release-24.11
git cherry-pick -x b7444e5d118ff7bc6091d17fae7a78ee8bf23566 c44d6d705d925ced0fcbcd2cbbe02a3e6632ac73
```
