From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-napalm-plugin: init at 0.3.1
Date: Fri, 17 Jan 2025 20:18:42 +0000
Message-ID: <374534.c2599125397@nixpkgs.nixlore.dev>
In-Reply-To: <374534@nixpkgs.nixlore.dev>
References: <374534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374534#issuecomment-2599125397
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374534-to-release-24.11 origin/release-24.11
cd .worktree/backport-374534-to-release-24.11
git switch --create backport-374534-to-release-24.11
git cherry-pick -x 29a536380ee8c5ba2810bc9e6ac756645b2efefc
```
