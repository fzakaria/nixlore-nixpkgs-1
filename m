From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Mon, 30 Sep 2024 17:23:45 +0000
Message-ID: <344849.r2338189781@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#pullrequestreview-2338189781
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We can go through and add the overrides for installQueries for the niche grammars later on a case by case basis, or try to do it now programmatically, either way, this PR is a massive improvement, as at least users are now easily able to do this themselves.

I agree it should be a goal to add true to these automatically eventually.

Reviewed-by: BirdeeHub <BirdeeHub@users.noreply.github.com>
