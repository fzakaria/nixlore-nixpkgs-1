From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbedtls: 3.5.1 -> 3.5.2, mbedtls_2: 2.28.6 -> 2.28.7
Date: Sat, 27 Jan 2024 22:18:22 +0000
Message-ID: <284131.c1913352048@nixpkgs.nixlore.dev>
In-Reply-To: <284131@nixpkgs.nixlore.dev>
References: <284131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284131#issuecomment-1913352048
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-284131-to-release-23.11 origin/release-23.11
cd .worktree/backport-284131-to-release-23.11
git switch --create backport-284131-to-release-23.11
git cherry-pick -x 2cc8aac7a435159ad1d248cb3178390892a73c5f 2e8a499d308dd48e0b8f977796c244d644ad8ae6
```
