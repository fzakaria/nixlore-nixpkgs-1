From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linux Kernel Updates for 2025-05-28
Date: Thu, 29 May 2025 19:12:57 +0000
Message-ID: <411791.c2920338515@nixpkgs.nixlore.dev>
In-Reply-To: <411791@nixpkgs.nixlore.dev>
References: <411791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411791#issuecomment-2920338515
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-411791-to-release-24.11 origin/release-24.11
cd .worktree/backport-411791-to-release-24.11
git switch --create backport-411791-to-release-24.11
git cherry-pick -x e552d5730abb3e9748f5fb8989dcc46bd1ea43bd 346546c62f62bb5773cf2a9f7963899020fd5c73 0a618b32b48a5612fc5ae5297af1104a28c76a88 ef6d124241d78c41a3b3e0029613598108daf1b5 abe861a47f1f1e11fa9be0c5f41bd71f0222e110 f542a79263a9a78bce6342afca43f19649e55ad5 261cda0517ec05cc5b4742a0dc49c7fdec2c64bc
```
