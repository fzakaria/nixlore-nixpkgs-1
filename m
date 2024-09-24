From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Tue, 24 Sep 2024 19:58:33 +0000
Message-ID: <343919.c2372254484@nixpkgs.nixlore.dev>
In-Reply-To: <343919@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#issuecomment-2372254484
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How come the `dcw-gmt` and `gshhg-gmt` packages are not build with `nixpkgs-review`? Is it because their output hash did not change with the change made in this PR?

Their source hashes didn't change nor did the build inputs?

I noticed that both of these are available on Github. DCW has updated to 2.2.0.
