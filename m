From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.django_4: 4.2.20 -> 4.2.21
Date: Wed, 07 May 2025 21:58:17 +0000
Message-ID: <405062.c2860488024@nixpkgs.nixlore.dev>
In-Reply-To: <405062@nixpkgs.nixlore.dev>
References: <405062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405062#issuecomment-2860488024
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-405062-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-405062-to-staging-24.11
git switch --create backport-405062-to-staging-24.11
git cherry-pick -x 27c193f7b7bdaef97479f4bbaab830c2356a66fc
```
