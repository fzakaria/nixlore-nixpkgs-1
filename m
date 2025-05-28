From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch CVE-2025-4947 and CVE-2025-5025 for WolfSSL backend
Date: Wed, 28 May 2025 18:23:37 +0000
Message-ID: <411667.c2917228290@nixpkgs.nixlore.dev>
In-Reply-To: <411667@nixpkgs.nixlore.dev>
References: <411667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411667#issuecomment-2917228290
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-411667-to-release-24.11 origin/release-24.11
cd .worktree/backport-411667-to-release-24.11
git switch --create backport-411667-to-release-24.11
git cherry-pick -x 21db980e6f6bb129fd973cb247702e6d1ecdf279
```
