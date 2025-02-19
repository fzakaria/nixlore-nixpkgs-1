From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: february 2025 releases
Date: Wed, 19 Feb 2025 14:00:27 +0000
Message-ID: <381484.c2668742665@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484#issuecomment-2668742665
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-381484-to-release-24.11 origin/release-24.11
cd .worktree/backport-381484-to-release-24.11
git switch --create backport-381484-to-release-24.11
git cherry-pick -x 9daef8fef075e38d1be163470b43386a8ff6301a e052beef878e79264ea61c1ab9d6b6a4d071568d b86de9c214d643ccd8d3e19e1b0a9a46d9d150be c0ecb34102a2b7e120ba0d92dffff73470125ccc 8d8a9543b21cb6fb5a1cd0536448da95b1df046e 383ceb66d1f04b5f6820fe1bff32db1c2058381f 0e971ddda5062488ea32c96711b1bd1dcfda17fe
```
