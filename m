From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waytrogen: 0.6.3 -> 0.6.7
Date: Tue, 04 Feb 2025 10:47:06 +0000
Message-ID: <378630.c2633533372@nixpkgs.nixlore.dev>
In-Reply-To: <378630@nixpkgs.nixlore.dev>
References: <378630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378630#issuecomment-2633533372
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378630-to-release-24.11 origin/release-24.11
cd .worktree/backport-378630-to-release-24.11
git switch --create backport-378630-to-release-24.11
git cherry-pick -x 23829c7e31c2fc94c34da4efd9d0532bd731bc82
```
