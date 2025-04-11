From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.plotly: 5.24.1 -> 6.0.1
Date: Fri, 11 Apr 2025 22:51:09 +0000
Message-ID: <397787.c2798137530@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787#issuecomment-2798137530
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't have to target staging for <500 python rebuilds, keep your sanity instead.

Btw, for the future: using `rebase --onto staging..master` to target a common ancestor between master and staging will allow you to build with help from the cache while still being able to target staging in the PR
