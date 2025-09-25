From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Thu, 25 Sep 2025 07:28:48 +0000
Message-ID: <420722.c3332545501@nixpkgs.nixlore.dev>
In-Reply-To: <420722@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#issuecomment-3332545501
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420722-to-release-25.05 origin/release-25.05
cd .worktree/backport-420722-to-release-25.05
git switch --create backport-420722-to-release-25.05
git cherry-pick -x 6e5554c44c2c70bea1e25e350f8153608972a672 65a1a7985a7024cce00cf77a688a9f08184f92b5
```
