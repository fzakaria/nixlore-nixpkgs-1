From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qownnotes: 25.1.5 -> 25.1.6
Date: Wed, 29 Jan 2025 20:39:57 +0000
Message-ID: <377623.c2622796855@nixpkgs.nixlore.dev>
In-Reply-To: <377623@nixpkgs.nixlore.dev>
References: <377623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377623#issuecomment-2622796855
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-377623-to-release-24.11 origin/release-24.11
cd .worktree/backport-377623-to-release-24.11
git switch --create backport-377623-to-release-24.11
git cherry-pick -x 47082f6caae6176d8b486fcb30c7a0adc6f91e90 2db0ef3a8da472a69341aecc7a2daf241b4c414b 54ddab9dff910352aee24d2116279169aa48de43 3b92f76bc53659705dcd2e94f009a696713d5011
```
