From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.33.0 -> 25.1.0
Date: Sun, 26 Jan 2025 14:50:44 +0000
Message-ID: <374918.c2614455911@nixpkgs.nixlore.dev>
In-Reply-To: <374918@nixpkgs.nixlore.dev>
References: <374918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374918#issuecomment-2614455911
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374918-to-release-24.11 origin/release-24.11
cd .worktree/backport-374918-to-release-24.11
git switch --create backport-374918-to-release-24.11
git cherry-pick -x 3051b1550a587c86bccf8b0ffef319862eeb4277
```
