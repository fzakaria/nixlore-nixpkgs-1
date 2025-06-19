From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_image: 1.2.12-unstable-2025-04-27 -> 1.2.12-unstable-2025-06-15
Date: Thu, 19 Jun 2025 19:34:48 +0000
Message-ID: <418209.r2943888676@nixpkgs.nixlore.dev>
In-Reply-To: <418209@nixpkgs.nixlore.dev>
References: <418209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418209#pullrequestreview-2943888676
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just updates to vendored deps which we don't use. Should be safe.

Of the failing packages `guile-sdl` also fails on `master` and I couldn't reproduce the `btanks` failure locally, so it's probably flaky.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
