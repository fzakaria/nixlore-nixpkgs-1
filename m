From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Kernel updates for 2025-06-04
Date: Thu, 05 Jun 2025 11:41:10 +0000
Message-ID: <413970.c2943844918@nixpkgs.nixlore.dev>
In-Reply-To: <413970@nixpkgs.nixlore.dev>
References: <413970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413970#issuecomment-2943844918
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-413970-to-release-25.05 origin/release-25.05
cd .worktree/backport-413970-to-release-25.05
git switch --create backport-413970-to-release-25.05
git cherry-pick -x 3aac00b659b351c05f2f818468c7d8054076c680 cf7e137ae9feeced3b397a60b83a819d8242f3cc e21df292407fcce5215ab402645847ae143cffac 1a8f6c1a58c5ba2f95b6340ffd2b5a797b678cbb 055441950dbc8e52d8c7c79179e8511c90481aba 34c78b3e6b9e6ecfdc7f15e0736ec2665ea758d3 535c5c25b76ec2e35cfa0420681182e9de855906 9a1847622677ebcc755d521d39bba56c8dea46bd
```
