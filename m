From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] varnish{60,76,77} security updates
Date: Thu, 15 May 2025 07:23:23 +0000
Message-ID: <407007.c2882827758@nixpkgs.nixlore.dev>
In-Reply-To: <407007@nixpkgs.nixlore.dev>
References: <407007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407007#issuecomment-2882827758
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407007-to-release-24.11 origin/release-24.11
cd .worktree/backport-407007-to-release-24.11
git switch --create backport-407007-to-release-24.11
git cherry-pick -x 495d053a6f3e66ad0e2bd0c682836dd1413d9e3d ae36141147442523ad611f45080566e33dcb7b65 8e09e92f117a8a1eaab47df4daa06aefe336f34b
```
