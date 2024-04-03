From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nbconvert: 7.16.2 -> 7.16.3
Date: Wed, 03 Apr 2024 10:46:00 +0000
Message-ID: <300031.c2034227571@nixpkgs.nixlore.dev>
In-Reply-To: <300031@nixpkgs.nixlore.dev>
References: <300031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300031#issuecomment-2034227571
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a couple of spot checks:

* `sage` builds fine for me on this branch even though it's marked as failed (very CPU intensive though)
* `python312Packages.osmnx` fails to build with this branch, but also fails on current `master`
* `python312Packages.cirq` likewise fails with this branch and on `master`

I feel like `nixpkgs-review` output would be a lot more useful if it attempted the build on current `master` as well and reported if it was already broken...
