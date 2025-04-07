From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gclient2nix: init
Date: Mon, 07 Apr 2025 10:08:18 +0000
Message-ID: <395290.c2782797144@nixpkgs.nixlore.dev>
In-Reply-To: <395290@nixpkgs.nixlore.dev>
References: <395290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395290#issuecomment-2782797144
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395290-to-release-24.11 origin/release-24.11
cd .worktree/backport-395290-to-release-24.11
git switch --create backport-395290-to-release-24.11
git cherry-pick -x 082d26cd4693ec2ff313a332e37f974fc45b4944 0e730af47a00c7cfde9d3865ca70eb2228d17f75 a4644ca638b55ebab93fb7e52a8e3436fadf985c fbca92b00c1044bead0bb37715e070e1ce0936fc c75383cd5d270af5a0afe654260c7dd1724fbf7a eadd13c7ad89a9a462e70876dff2fbf159efc671 17ad4182b0f3a95b0901df9d2198afe18c30cae3
```
