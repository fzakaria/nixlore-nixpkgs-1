From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: 23.0.6 -> 23.0.7
Date: Sat, 18 May 2024 19:27:52 +0000
Message-ID: <290637.c2118983567@nixpkgs.nixlore.dev>
In-Reply-To: <290637@nixpkgs.nixlore.dev>
References: <290637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290637#issuecomment-2118983567
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290637-to-release-23.11 origin/release-23.11
cd .worktree/backport-290637-to-release-23.11
git switch --create backport-290637-to-release-23.11
git cherry-pick -x edc6a7a312c4f914f9bded421efa6f0b1b715693 68a4e0db6d204eb86962b80cfb45a5a6208515f8
```
