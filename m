From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.102 -> 1.11.103
Date: Wed, 11 Jun 2025 16:02:50 +0000
Message-ID: <415625.c2963384997@nixpkgs.nixlore.dev>
In-Reply-To: <415625@nixpkgs.nixlore.dev>
References: <415625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415625#issuecomment-2963384997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415625-to-release-24.11 origin/release-24.11
cd .worktree/backport-415625-to-release-24.11
git switch --create backport-415625-to-release-24.11
git cherry-pick -x fb45b32dd4f65de012182f0225134cf2ca3919f4 1a569c60372f58b16f1cd31848edabec1272dfe7
```
