From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyrun: 0-unstable-2024-11-08 -> 0-unstable-2024-12-27
Date: Wed, 01 Jan 2025 10:57:11 +0000
Message-ID: <369731.c2566957077@nixpkgs.nixlore.dev>
In-Reply-To: <369731@nixpkgs.nixlore.dev>
References: <369731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369731#issuecomment-2566957077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-369731-to-release-24.11 origin/release-24.11
cd .worktree/backport-369731-to-release-24.11
git switch --create backport-369731-to-release-24.11
git cherry-pick -x 7d780b94f30f8398762707614deea081f2b393ad
```
