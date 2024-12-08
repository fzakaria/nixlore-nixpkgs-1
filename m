From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect: Reinstate v1
Date: Sun, 08 Dec 2024 20:01:44 +0000
Message-ID: <355758.c2526356706@nixpkgs.nixlore.dev>
In-Reply-To: <355758@nixpkgs.nixlore.dev>
References: <355758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355758#issuecomment-2526356706
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-355758-to-release-24.11 origin/release-24.11
cd .worktree/backport-355758-to-release-24.11
git switch --create backport-355758-to-release-24.11
git cherry-pick -x 8f2fa04fd99a0159c902f1d42e6b1633c4811ba1 0b399eef248af7b228c9c56ab73eddbd88c13e14 b6bac07973d4599fc86f8abc5c565a8bfc58edc7
```
