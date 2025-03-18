From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support finalAttrs through lib.extendMkDerivation
Date: Tue, 18 Mar 2025 20:33:04 +0000
Message-ID: <390099.c2734650222@nixpkgs.nixlore.dev>
In-Reply-To: <390099@nixpkgs.nixlore.dev>
References: <390099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390099#issuecomment-2734650222
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-390099-to-release-24.11 origin/release-24.11
cd .worktree/backport-390099-to-release-24.11
git switch --create backport-390099-to-release-24.11
git cherry-pick -x 70ae16e6bff005ab5ab40090a0dae4b92fad6a57 e6ca2b65cae19e23191213efc04b6341d61947f6 43bf9e325cd1599d88740e4f52f476cf7afad366
```
