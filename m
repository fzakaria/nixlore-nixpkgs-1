From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: january 2025 releases
Date: Thu, 16 Jan 2025 22:25:14 +0000
Message-ID: <374284.c2597032459@nixpkgs.nixlore.dev>
In-Reply-To: <374284@nixpkgs.nixlore.dev>
References: <374284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374284#issuecomment-2597032459
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374284-to-release-24.11 origin/release-24.11
cd .worktree/backport-374284-to-release-24.11
git switch --create backport-374284-to-release-24.11
git cherry-pick -x adf826603a90066cbc28a48d04ffdd448a80c4bd d3c694126d6d1b2561307fa6e1fadee62d324ca2 3d8f84280a624eec0e719d7876220a956d761010 5283ce224aa562713db3e88409f8679a50651c06 a4328dfc50c71173718bc9ebb1c171398881a2ae fd07596422259f3d857707ed2ea045ae96d9dc58 3bacccdd76f271adab1f53fe447c8dc9a95c2d76 6773840ab04162f3b6bede9d8370152f072d66cc af8d5fafa88e76257a9e42a46e2d165e6538a24b
```
