From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmap: init at 0.36-unstable-2024-08-20
Date: Tue, 18 Jun 2024 03:37:03 +0000
Message-ID: <320346.c2174922833@nixpkgs.nixlore.dev>
In-Reply-To: <320346@nixpkgs.nixlore.dev>
References: <320346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320346#issuecomment-2174922833
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval is failing because of missing maintainer.

You could `cherry-pick` the commit that adds yourself as maintainer. And use same cherry-pick for all your PRs, it won't duplicate it. And on rebasing it will merge fine.
