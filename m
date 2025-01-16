From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: 8.10.2 -> 8.12
Date: Thu, 16 Jan 2025 12:59:50 +0000
Message-ID: <356109.c2595569068@nixpkgs.nixlore.dev>
In-Reply-To: <356109@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109#issuecomment-2595569068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356109-to-release-24.11 origin/release-24.11
cd .worktree/backport-356109-to-release-24.11
git switch --create backport-356109-to-release-24.11
git cherry-pick -x 9ca9394a64f76ec0eedb37ba20407a6e78afe23d 6082098609b0c9ef65939c5e64523043a69a7947 29503f955b8e94ce97824a20192484eb10e6f1ff 779b6255fd6e477290b9bd3e3956bfe79d60d7a9 cd6a44e1b73455c5abe91482e57e10609853c904 a3b161e1f6aef25df3ae51a5f9eee8fc338fd011 eb43df3e281f05d50107e5771a3b1ddc47bb62e6 f26a825e8bba322f0862e2cd4c6f86d548637e97 abf3eaf9337a04b5cadd960fa9f9936b43123b76
```
