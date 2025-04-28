From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-bin(x86_64-linux; aarch64-linux; darwin): 7.47.0 -> 7.52.0; signal-desktop-bin: replace apple emoji sheets
Date: Mon, 28 Apr 2025 07:48:05 +0000
Message-ID: <400945.c2834278515@nixpkgs.nixlore.dev>
In-Reply-To: <400945@nixpkgs.nixlore.dev>
References: <400945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400945#issuecomment-2834278515
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400945-to-release-24.11 origin/release-24.11
cd .worktree/backport-400945-to-release-24.11
git switch --create backport-400945-to-release-24.11
git cherry-pick -x b70b0946e8626c640d5c8f2785f32723df3bc4b1 a4b9dd0a279ea8bd91c0620e263dab3824904b3a 81ce4062b91a1865ad496d3bdfd388fe3fc654e9 0599ee40a977197e029c4f8ed9d88974aaabd676 4712c0b2d908862d09061fcaf12b7ac8bcee628e
```
