From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ciscoPacketTracer8: fix script modules
Date: Wed, 14 May 2025 18:11:09 +0000
Message-ID: <356289.c2881111140@nixpkgs.nixlore.dev>
In-Reply-To: <356289@nixpkgs.nixlore.dev>
References: <356289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356289#issuecomment-2881111140
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356289-to-release-24.11 origin/release-24.11
cd .worktree/backport-356289-to-release-24.11
git switch --create backport-356289-to-release-24.11
git cherry-pick -x f2b47bffd00ba103eea3bcc62b3926892d14805d b5047459f9ccb75c513e2b06014711333f501dd0 aeb72d953458ca682d8dacf93545bcad4343d0ec 46041f4f37a762e533a70bb897c27f13c24edd59 f8e91e908e33ceb61418cc75e9bee24af93d4948 a67194f905f0b41d072e0485a2574feb44df5ba9
```
