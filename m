From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Mon, 17 Jun 2024 18:53:50 +0000
Message-ID: <310617.c2174205916@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2174205916
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I reformatted it as last commit (no time for resolving conflicts right now :-).

Indeed the rebase wasn't trivial :) Now it is done.

> Also, is there any advantage of adding the `finalAttrs` parameter if it is not used in the actual Nix expression? I don't think so and I believe that it makes evaluation a bit slower.

Yes. Using `rec` is slower then evaluating a function.

> Addressed most of @doronbehar's comments.

So I hadn't had the patience to wait for it to be perfect, so I did it all myself. Your final approval on my changes will be great, if not, I'll simply wait for CI.
