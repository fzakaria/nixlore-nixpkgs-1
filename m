From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 17 Jan 2025 13:34:07 +0000
Message-ID: <357717.c2598380494@nixpkgs.nixlore.dev>
In-Reply-To: <357717@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#issuecomment-2598380494
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357717-to-release-24.11 origin/release-24.11
cd .worktree/backport-357717-to-release-24.11
git switch --create backport-357717-to-release-24.11
git cherry-pick -x aa0a26280dbc13f7fd02b4b30b1629720dd532b4 2b2a669741df5025854714a9bb4ee61b02aef682 b96c4a67b9b8438039bb109b88cf03e7429dc27d d31bf00e2baf9144de90e24a508b3bec79bbcd26 4abc3dfc2811e49e4f79c874cba7460b0e22fc60 7e33e470df5dcbb9c84d6a08a1128953c4281e17 81001625a7a756dbfc50fbe5ae75d52b26c93e3f a810c07ff275612177aa5aed5bf37ec7658577de 2b56a916ca59813eb73fd12ba42d8c335f21b4ef 7411b8562915f37d5dec7127b89cf34aabcc1424 1c07d92099551535ed7f74d64c87aca4a6c6514b 591ebd39fb053579566ffe15519c71a4e29b0788
```
