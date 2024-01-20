From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Kernel updates for 2024-01-20
Date: Sat, 20 Jan 2024 12:27:25 +0000
Message-ID: <282314.c1902082131@nixpkgs.nixlore.dev>
In-Reply-To: <282314@nixpkgs.nixlore.dev>
References: <282314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282314#issuecomment-1902082131
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-282314-to-release-23.11 origin/release-23.11
cd .worktree/backport-282314-to-release-23.11
git switch --create backport-282314-to-release-23.11
git cherry-pick -x ce170c383021d808fb6d155aef3c94bc8cdb1f13 1b37d0076d3d50520417dc513bf0fed34d55229d 0f60060f296515d84acfbecd64799e86150b8e42 a2564db22080fcd160a8ee042cdaecdefe521625 ee940f36449548d669ba440d2a2ee8395877e48e f0b41786994feb3660165498136a6344c5d9751c 22184190bba3b64d325707262dbea312f28c0bbb cb75668c47829b3ae996a2a25d5e66c6d0041477 18d7932a21a98b54118eed8c2f0943b870bef6b4 6b62de992a99c899bfa27b8b93d4921faa1ba09c
```
