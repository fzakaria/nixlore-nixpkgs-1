From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envision: autopatchelf after build
Date: Mon, 16 Dec 2024 11:39:16 +0000
Message-ID: <359156.c2545389594@nixpkgs.nixlore.dev>
In-Reply-To: <359156@nixpkgs.nixlore.dev>
References: <359156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359156#issuecomment-2545389594
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-359156-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-359156-to-staging-24.11
git switch --create backport-359156-to-staging-24.11
git cherry-pick -x 504c876ec6e152569049838ad6d738e1d00deee3 62b63369425bdede6d6f9a4092f39d8283dfcc46 cb45ad8681f07c57ebff47a7b827cb9927f6d028
```
