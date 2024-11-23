From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scx: 1.0.5 -> 1.0.6; build all rust subpackages together
Date: Sat, 23 Nov 2024 14:14:17 +0000
Message-ID: <358154.c2495493445@nixpkgs.nixlore.dev>
In-Reply-To: <358154@nixpkgs.nixlore.dev>
References: <358154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358154#issuecomment-2495493445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358154-to-release-24.11 origin/release-24.11
cd .worktree/backport-358154-to-release-24.11
git switch --create backport-358154-to-release-24.11
git cherry-pick -x d285c731edc0a72abb16cb06c0f8c13234342499 b51fd13e16f29d4fc1f556cb995a482683bb17c1 b284c986f12984eac5f476538aa7407dea071e73 6a0186a14d5e5eb8aad314e23f76d450686202c6 b10effcf0fb78504d4176ef39d190710d18279a8 a08c650eb557071bfbec186e75a5bcfdbdcb5bac 9480c8be07f51fd1f750342cf368ef5682b6da15
```
