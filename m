From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tpm2-pkcs11: 1.9.0 -> 1.9.1 + adopt
Date: Wed, 05 Mar 2025 08:40:39 +0000
Message-ID: <378737.c2700233634@nixpkgs.nixlore.dev>
In-Reply-To: <378737@nixpkgs.nixlore.dev>
References: <378737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378737#issuecomment-2700233634
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378737-to-release-24.11 origin/release-24.11
cd .worktree/backport-378737-to-release-24.11
git switch --create backport-378737-to-release-24.11
git cherry-pick -x f7ee78c68266d5b3fdb77b721cbbb667eca60912 de85fc8eadf19ed375d229db4b4aee2eddf87277 1488556bd4380a84ce2314a70697bfd28b3220ce
```
