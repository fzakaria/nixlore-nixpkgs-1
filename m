From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: 0.8.7 -> 0.8.8
Date: Mon, 23 Jun 2025 15:57:52 +0000
Message-ID: <419302.c2997029926@nixpkgs.nixlore.dev>
In-Reply-To: <419302@nixpkgs.nixlore.dev>
References: <419302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419302#issuecomment-2997029926
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sandydoo are you sure this will conflict?

I removed the ghc9_4 packages, since elm-format was the last one in there. But now elm-instrument is in there.

UPD: Rebasing on top of haskell-updates. Hang tight everyone.
