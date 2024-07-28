From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pprintpp: drop nose dependency
Date: Sun, 28 Jul 2024 22:33:38 +0000
Message-ID: <330705.r2203603779@nixpkgs.nixlore.dev>
In-Reply-To: <330705@nixpkgs.nixlore.dev>
References: <330705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330705#pullrequestreview-2203603779
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s a fork, https://github.com/joaonc/pprintpp2, that contains a port to pytest. It looks like upstream [was interested in merging its changes](https://github.com/wolever/pprintpp/pull/30), but it never happened. Maybe we should switch to that fork, or at least source the pytest patch from `9c65ae8e89ddb71d58153b1531dc969a5948d244`. I see that you have some tests seemingly working that are skipped in that patch, although I also wonder if the parameterized tests are actually getting run correctly in this version? https://github.com/wolever/parameterized/issues/167 suggests that the library they use might not work with current pytest versions.

I need to sleep soon so I’ll dig into this further another day unless you beat me to it.
