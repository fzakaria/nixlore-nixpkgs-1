From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildVscodeExtension: support `finalAttrs` through `lib.extendMkDerivation`
Date: Tue, 18 Mar 2025 20:33:23 +0000
Message-ID: <390180.c2734651304@nixpkgs.nixlore.dev>
In-Reply-To: <390180@nixpkgs.nixlore.dev>
References: <390180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390180#issuecomment-2734651304
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390180-to-release-24.11 origin/release-24.11
cd .worktree/backport-390180-to-release-24.11
git switch --create backport-390180-to-release-24.11
git cherry-pick -x f0f9bdd5774e1f163d1d6f8d9aa7ecb90332ccac 82d30e0d4fb1275fc148498eaafe42bc04966733 7e022a68d457d9ece55c65b0b755c9e0eec491c6
```
