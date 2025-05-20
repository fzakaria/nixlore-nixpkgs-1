From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.28.0 -> 0.29.0
Date: Tue, 20 May 2025 22:46:41 +0000
Message-ID: <409082.c2895997054@nixpkgs.nixlore.dev>
In-Reply-To: <409082@nixpkgs.nixlore.dev>
References: <409082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409082#issuecomment-2895997054
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-409082-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-409082-to-staging-24.11
git switch --create backport-409082-to-staging-24.11
git cherry-pick -x fdfc65da928f1e0d06002ed1d6cfb21316e7ec6c
```
