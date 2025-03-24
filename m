From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 134.0.6998.88 -> 134.0.6998.165
Date: Mon, 24 Mar 2025 18:36:29 +0000
Message-ID: <392809.c2749074058@nixpkgs.nixlore.dev>
In-Reply-To: <392809@nixpkgs.nixlore.dev>
References: <392809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392809#issuecomment-2749074058
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392809-to-release-24.11 origin/release-24.11
cd .worktree/backport-392809-to-release-24.11
git switch --create backport-392809-to-release-24.11
git cherry-pick -x c63de0f864537437b9ae7b03188a98dc8f682cd7
```
