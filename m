From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-23.11] netbird: 0.26.0 -> 0.27.2
Date: Wed, 10 Apr 2024 19:37:56 +0000
Message-ID: <303184.c2048302145@nixpkgs.nixlore.dev>
In-Reply-To: <303184@nixpkgs.nixlore.dev>
References: <303184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303184#issuecomment-2048302145
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backported commits are expected to contain the reference from the `master` branch. Can you cherry-picj them with `git cherry-pick -x ...` (that's the reason of the failure of the Check cherry-picks workflow)?

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
