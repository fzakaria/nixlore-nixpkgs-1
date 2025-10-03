From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl_3_{6,7,8}: drop
Date: Fri, 03 Oct 2025 09:04:34 +0000
Message-ID: <419383.c3364878079@nixpkgs.nixlore.dev>
In-Reply-To: <419383@nixpkgs.nixlore.dev>
References: <419383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419383#issuecomment-3364878079
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419383-to-release-25.05 origin/release-25.05
cd .worktree/backport-419383-to-release-25.05
git switch --create backport-419383-to-release-25.05
git cherry-pick -x 332a5130e4ca343fd7482c6f9c077e7859c4e082 45bbfd7c49617fa7d100b08d9e76b8000857f4b1
```
