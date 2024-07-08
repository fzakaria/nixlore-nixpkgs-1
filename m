From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox: 127.0.2 -> 128.0; 115.12.0esr -> 115.13.0esr; init 128.0esr
Date: Mon, 08 Jul 2024 23:39:26 +0000
Message-ID: <325594.c2215527549@nixpkgs.nixlore.dev>
In-Reply-To: <325594@nixpkgs.nixlore.dev>
References: <325594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325594#issuecomment-2215527549
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325594-to-release-24.05 origin/release-24.05
cd .worktree/backport-325594-to-release-24.05
git switch --create backport-325594-to-release-24.05
git cherry-pick -x de3f527ee09300b92b60e16a6035c26ab83e5424 749e619f71306f24f6a383f35a1ca7eced4d28c4 7956e3ce0dad0d6e95f37aa03f490f73ab58a6c4 6d85f70d354a36ed959d154c81854d38e62ef61c
```
