From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogmouth: add missing `xdg` dependency
Date: Thu, 18 Jan 2024 20:56:20 +0000
Message-ID: <281861.c1899191466@nixpkgs.nixlore.dev>
In-Reply-To: <281861@nixpkgs.nixlore.dev>
References: <281861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281861#issuecomment-1899191466
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> likely the better fix would be to extend the `sed` call further to find whatever does the failing dependency check.

I think it's more likely that one of the other build inputs removed `xdg` from its `propagatedBuildInputs`. The Hydra error doesn't originate from the code itself AFAICT
