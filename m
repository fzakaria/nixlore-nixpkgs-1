From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslh: 2.2.3 -> 2.2.4
Date: Tue, 10 Jun 2025 19:35:34 +0000
Message-ID: <415111.c2960384584@nixpkgs.nixlore.dev>
In-Reply-To: <415111@nixpkgs.nixlore.dev>
References: <415111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415111#issuecomment-2960384584
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415111-to-release-24.11 origin/release-24.11
cd .worktree/backport-415111-to-release-24.11
git switch --create backport-415111-to-release-24.11
git cherry-pick -x 1af0a950e5fec769215e0c0f249fc53607a4bfb8
```
