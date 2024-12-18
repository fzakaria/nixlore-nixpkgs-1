From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Linux Kernel Updates for 2024-12-18
Date: Wed, 18 Dec 2024 15:27:18 +0000
Message-ID: <366179.c2551616464@nixpkgs.nixlore.dev>
In-Reply-To: <366179@nixpkgs.nixlore.dev>
References: <366179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366179#issuecomment-2551616464
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-366179-to-release-24.05 origin/release-24.05
cd .worktree/backport-366179-to-release-24.05
git switch --create backport-366179-to-release-24.05
git cherry-pick -x eefc9e46723e41e1412e9419ff82f2b4c49ca16c 1a756583ca8b2df2c2e216820a9194a7c3526c6b 2a7bfb143955d31bedc57f5ad0e5485e39c53087 e8cb79f4da2dc44a104e2b3e5ed4d2dd7ec3b118 06527f1cb047d842fc98578b771eea238f8fa033 c9cde201c929fef5d4a1d8e782e951ffc6106e91 f0ca22e88ccce1fdfd2c50fb3057e36d78c78a3a 22a7e8a9a14320b453460097e2c43aaf9188ce78 a31198c2e349d90183e1412b699ee2bf0b540940 c0b5a814a15d32f09f3c3c68f3ab6ec2a5c7b536 9eae2f774da975a5d8f9f97ce6d9cbdb906bd9d4 145a5266840da79dcf41bc324070b200959a5195
```
