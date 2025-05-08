From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: minor improvements
Date: Thu, 08 May 2025 06:41:21 +0000
Message-ID: <404501.r2823988967@nixpkgs.nixlore.dev>
In-Reply-To: <404501@nixpkgs.nixlore.dev>
References: <404501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404501#pullrequestreview-2823988967
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Even if it might be redundant, isn't it better to keep the explicit replacing of SDL2 around in the tests, both for the sake of making it obvious what the tests are actually testing, but also in case someone is using an overlay that changes what `SDL2` is pointing to or something?

Otherwise looks good to me.

Reviewed-by: nadiaholmquist <nadiaholmquist@users.noreply.github.com>
