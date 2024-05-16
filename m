From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}{-bin}-unwrapped: 126.0b5 -> 127.0b2
Date: Thu, 16 May 2024 20:46:01 +0000
Message-ID: <312284.c2116147339@nixpkgs.nixlore.dev>
In-Reply-To: <312284@nixpkgs.nixlore.dev>
References: <312284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312284#issuecomment-2116147339
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312284-to-release-23.11 origin/release-23.11
cd .worktree/backport-312284-to-release-23.11
git switch --create backport-312284-to-release-23.11
git cherry-pick -x 4fdfcf9c4dda0a1bf4cd1210e4cb27c40f2521b8 ba8eaf3e4ae914c7153819c6223f557ae60bcda7 2f2bd09ee8c9bff4ccc1e4953748b706ec84389d 5f74b68cb00697e1bb718b836548757ec8154184
```
