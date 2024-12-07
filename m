From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] datadog-agent: 7.50.3 -> 7.56.2
Date: Sat, 07 Dec 2024 17:42:04 +0000
Message-ID: <358927.c2525257256@nixpkgs.nixlore.dev>
In-Reply-To: <358927@nixpkgs.nixlore.dev>
References: <358927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358927#issuecomment-2525257256
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358927-to-release-24.11 origin/release-24.11
cd .worktree/backport-358927-to-release-24.11
git switch --create backport-358927-to-release-24.11
git cherry-pick -x ede0d4bd24d538b0b1863ab8488bdfb4ac2f83aa 5121d2de488bacefa7bdff9c2fb0e2e3633749c3 2ba6271eccf51714b8a8858059646dffbd63ae98 bbcd0f30526ddf8bc406bec429251faf1667a2d2 b6788a461272886f9dda218ab1b5b2006607309a
```
