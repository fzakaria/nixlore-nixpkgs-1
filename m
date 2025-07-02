From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coiled: 1.103.1 -> 1.106.0
Date: Wed, 02 Jul 2025 12:34:20 +0000
Message-ID: <421218.c3027708864@nixpkgs.nixlore.dev>
In-Reply-To: <421218@nixpkgs.nixlore.dev>
References: <421218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421218#issuecomment-3027708864
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why `mirakuru` package starts to build, but seems like `mirakuru` fails to build only on `x86_64_darwin` as one of the `test` failed [c.f](https://github.com/daspk04/nixpkgs-review-gha/actions/runs/16004159310/job/45146536786#step:6:2402), however this package isn't a direct dependency for `coiled`. It's a bit difficult to debug as I don't have a `x86_64-darwin` machine to reproduce this. 

However I approve this as the failing package seems unrelated to `coiled`.
