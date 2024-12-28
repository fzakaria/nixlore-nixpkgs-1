From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-greemdev: 1.2.76 -> 1.2.78
Date: Sat, 28 Dec 2024 16:22:26 +0000
Message-ID: <368059.c2564372971@nixpkgs.nixlore.dev>
In-Reply-To: <368059@nixpkgs.nixlore.dev>
References: <368059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368059#issuecomment-2564372971
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-368059-to-release-24.11 origin/release-24.11
cd .worktree/backport-368059-to-release-24.11
git switch --create backport-368059-to-release-24.11
git cherry-pick -x 175a31ec1e6c199ecf7662e2746ef339e22c7e21
```
