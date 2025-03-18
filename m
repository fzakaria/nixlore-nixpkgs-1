From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: march 2025 updates
Date: Tue, 18 Mar 2025 23:26:32 +0000
Message-ID: <389338.c2734946380@nixpkgs.nixlore.dev>
In-Reply-To: <389338@nixpkgs.nixlore.dev>
References: <389338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389338#issuecomment-2734946380
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389338-to-release-24.11 origin/release-24.11
cd .worktree/backport-389338-to-release-24.11
git switch --create backport-389338-to-release-24.11
git cherry-pick -x d15a6e6b2572e8bc0644a4935ec1829640f93929 45d0f11a49974592caeb2079cdc8992af6bace7c 4d01d76ba5d49e3814505cd364d7a520eb82633c 0f6c046817d5754e5f4164a53481a6e42032d29a 1d0781023e310079bb373dc64f60df5c2eadd72f f67cb27de2c6e7ccfc4670d4b89a7058421a106c
```
