From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal-solver: fix issue with pyton-runtime-deps-check
Date: Thu, 18 Jan 2024 15:54:40 +0000
Message-ID: <281578.c1898752587@nixpkgs.nixlore.dev>
In-Reply-To: <281578@nixpkgs.nixlore.dev>
References: <281578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281578#issuecomment-1898752587
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador -- FYI: due to [NixOS/ofborg#577](https://github.com/NixOS/ofborg/issues/577) commits using `python3Packages` will not get built. commits need to be named `python311Packages.deal-solver` or `python312Packages.deal-solver` for ofborg to automatically generate test builds based off of the PR.
