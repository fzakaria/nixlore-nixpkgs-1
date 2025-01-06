From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] butterfly: 2.2.2 -> 2.2.3
Date: Mon, 06 Jan 2025 13:04:15 +0000
Message-ID: <367867.c2573070830@nixpkgs.nixlore.dev>
In-Reply-To: <367867@nixpkgs.nixlore.dev>
References: <367867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367867#issuecomment-2573070830
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367867-to-release-24.11 origin/release-24.11
cd .worktree/backport-367867-to-release-24.11
git switch --create backport-367867-to-release-24.11
git cherry-pick -x afbf117bf4ba97d166858de668f91d4efdaf9e05 13beb4934686483f6f9ed89d8c78f7ea6e696c02
```
