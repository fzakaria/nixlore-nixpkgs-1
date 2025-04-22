From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 3.6.2 -> 3.6.3
Date: Tue, 22 Apr 2025 21:39:50 +0000
Message-ID: <392980.c2822541868@nixpkgs.nixlore.dev>
In-Reply-To: <392980@nixpkgs.nixlore.dev>
References: <392980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392980#issuecomment-2822541868
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-392980-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-392980-to-staging-24.11
git switch --create backport-392980-to-staging-24.11
git cherry-pick -x 366adcc463cc3175a34876da10a35f08be30a544
```
