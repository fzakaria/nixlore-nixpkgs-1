From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: eventlet
Date: Wed, 06 Dec 2023 12:39:19 +0000
Message-ID: <272430.c1842785167@nixpkgs.nixlore.dev>
In-Reply-To: <272430@nixpkgs.nixlore.dev>
References: <272430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272430#issuecomment-1842785167
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, still errors without optimizations. I also just tried `python311` instead of `python311Full` and it didn't error (because the `werkzeug->watchdog->eventlet` dependency chain isn't included? I can't find the docs on what extra stuff the "full" Python drvs include.)
