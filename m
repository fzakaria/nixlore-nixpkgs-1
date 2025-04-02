From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixVersions.nix_2_27: init (and refactor _2_26)
Date: Wed, 02 Apr 2025 21:37:10 +0000
Message-ID: <394957.c2773796240@nixpkgs.nixlore.dev>
In-Reply-To: <394957@nixpkgs.nixlore.dev>
References: <394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394957#issuecomment-2773796240
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394957-to-release-24.11 origin/release-24.11
cd .worktree/backport-394957-to-release-24.11
git switch --create backport-394957-to-release-24.11
git cherry-pick -x 9aa683efe7f6e3fbba92bdace135c837f7355f65 b3e4affac617de7cbcec49d243fb082d9ff362f2 6b1e3742ec7ea8ba091819ecd304097fbd63e4b9 d087e8e79806ce27b8003352757fd96fef0b91b8 f670684a7650720185933df4a7fa26e5604928d3 53fa5868682ec3d5eb7c79487357a61799cf3f31 a4f7e161b380b35b2f7bc432659a95fd71254ad8
```
