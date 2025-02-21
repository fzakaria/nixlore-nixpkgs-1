From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: home-assistant (caused by uv upgrade 0.6.1 -> 0.6.2)
Date: Fri, 21 Feb 2025 01:47:29 +0000
Message-ID: <383777.c2673151379@nixpkgs.nixlore.dev>
In-Reply-To: <383777@nixpkgs.nixlore.dev>
References: <383777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383777#issuecomment-2673151379
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> test_setup_hass_takes_longer_than_log_slow_startup

That looks like your machine is too slow/busy to run the test suite. Maybe try lowering the number of cores.

The alternative would be that this particular test is racy, but I've never seen it before.
