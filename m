From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] bookstack: 24.05.3 -> 24.05.4
Date: Wed, 04 Sep 2024 11:13:35 +0000
Message-ID: <339492.c2328625280@nixpkgs.nixlore.dev>
In-Reply-To: <339492@nixpkgs.nixlore.dev>
References: <339492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339492#issuecomment-2328625280
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've checked the changes and they match what the latest master has. i think this cherry-pick test fails as NixOS 24.04 had bookstack upgrade  v24.05.3 -> v24.05.4 and the unstable had v24.05.2 -> v24.05.4.

So when i cherry-picked it, i used `--strategy-option theirs` and merged the new changes. Should work fine as the final file is same as whats on master.

@SuperSandro2000
