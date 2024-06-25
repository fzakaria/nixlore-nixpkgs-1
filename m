From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.2.3-2 -> 1.2.6
Date: Tue, 25 Jun 2024 12:07:46 +0000
Message-ID: <322180.c2188765838@nixpkgs.nixlore.dev>
In-Reply-To: <322180@nixpkgs.nixlore.dev>
References: <322180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322180#issuecomment-2188765838
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-322180-to-release-23.11 origin/release-23.11
cd .worktree/backport-322180-to-release-23.11
git switch --create backport-322180-to-release-23.11
git cherry-pick -x daa7361491e018a6bb0d336dbfae55750c264513
```
