From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.netbox-floorplan-plugin: init at 0.6.0
Date: Fri, 17 Jan 2025 20:17:34 +0000
Message-ID: <374618.c2599123871@nixpkgs.nixlore.dev>
In-Reply-To: <374618@nixpkgs.nixlore.dev>
References: <374618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374618#issuecomment-2599123871
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374618-to-release-24.11 origin/release-24.11
cd .worktree/backport-374618-to-release-24.11
git switch --create backport-374618-to-release-24.11
git cherry-pick -x 80dec5fc1e0cb7cfde52881fa942c8ece9de339a 99e52855258efcd316dacd1454815260fd84841c
```
