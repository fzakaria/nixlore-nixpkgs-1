From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] build-support/php: refactor build scripts
Date: Tue, 18 Mar 2025 19:48:06 +0000
Message-ID: <386757.c2734538470@nixpkgs.nixlore.dev>
In-Reply-To: <386757@nixpkgs.nixlore.dev>
References: <386757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386757#issuecomment-2734538470
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-386757-to-release-24.11 origin/release-24.11
cd .worktree/backport-386757-to-release-24.11
git switch --create backport-386757-to-release-24.11
git cherry-pick -x 5387f9cc48c937a238ef9e6e7cebf9ccac14672d 25e851d0887cb5ca31b77ab038ac6490de1b4875 2e4faebd4d9e4dee920a2c884e0d37cd44a5625e 47f6b52a456670c292d42971f42f430137b6307a 874a6d7d366380bee5c87bf98b90ff6fad7a718c 7e70611b1ed00f61e2ea8da5a6f871ec2a06f6ea e7304f587a2d632839cb7481a9965f7309bc08d9 66d96a76b590edf9fd4f749ad9ad644f762a748e 6e8e6c413d7a189f85d3319b9e0ade14296eda53 1de8208e4a542d10b5fdfd52c35f6f2221f2df24 489ac4817f5ed4101d9865a551622ce80ec87a7f 64b246657df86cde5a8ff8f713fbd3721cb6b598 c0999f435e35bbee0968af460bc4db84bf9f6b11 1afb093ed66dcdd354ed1518ccbf46d4ea79503d
```
