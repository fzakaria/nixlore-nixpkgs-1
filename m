From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support fixed-point arguments via lib.extendMkDerivation
Date: Wed, 19 Mar 2025 22:43:19 +0000
Message-ID: <382550.c2738356181@nixpkgs.nixlore.dev>
In-Reply-To: <382550@nixpkgs.nixlore.dev>
References: <382550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382550#issuecomment-2738356181
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382550-to-release-24.11 origin/release-24.11
cd .worktree/backport-382550-to-release-24.11
git switch --create backport-382550-to-release-24.11
git cherry-pick -x 016ba92a432222dbbaa249720373d1c4386d4523 7609cbad7cfbee711150ce754c51f6a2ca5fce28 721751bd2326dad2902a81c80a21f621e79e5fd0 31e261a67af18d09bba1ea6b76e997ab25356aac
```
