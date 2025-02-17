From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron{-source,-bin,-chromedriver}: 32.3.0 -> 32.3.1, 33.4.0 -> 33.4.1, 34.1.1 -> 34.2.0
Date: Mon, 17 Feb 2025 13:02:10 +0000
Message-ID: <382361.c2663058387@nixpkgs.nixlore.dev>
In-Reply-To: <382361@nixpkgs.nixlore.dev>
References: <382361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382361#issuecomment-2663058387
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382361-to-release-24.11 origin/release-24.11
cd .worktree/backport-382361-to-release-24.11
git switch --create backport-382361-to-release-24.11
git cherry-pick -x e9e80851ca89e5c5f956a767bd88e1e59b8e2e08 51a2d757f843d1f6222f5c5597c5dd555ecc9149 00f656d209ad81944f20c1346b1d3e0a9fa3fc89 6b1989f61a4fa7417596073bcd37dcafc14bff11 003f8f4024c02246c7b6941a05d14a89f487dfd5 4b382b0464d8ab5dec60b46004c55b48dc7b5af7 85c576ba9b799ed349a68d3305f675a57de5620e 6dc8694a88e65a8ff721722695aad026709974ab 3f514d36a7c353152c22e72a36f1edd2f4b7c960
```
