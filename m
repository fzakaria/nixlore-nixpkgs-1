From: "tobixen" <tobixen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caldav: 1.6.0 -> 2.0.1
Date: Sat, 28 Jun 2025 05:16:18 +0000
Message-ID: <419455.c3014974984@nixpkgs.nixlore.dev>
In-Reply-To: <419455@nixpkgs.nixlore.dev>
References: <419455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419455#issuecomment-3014974984
X-GitHub-Login: tobixen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref the changelog, the difference between version 2.0.0 and 2.0.1 is that I tried to use niquests, a fork of requests in 2.0.0.  This does solve some reported issues and fixes support for HTTP/2 among other things.  Unfortunately it seems like the developer of niquests put a lot of work into reforming the whole http ecosystem in python, without smooth cooperation with the rest of the environment, so the niquest library depends on quite some other forked libraries as well.  I was requested to revert this change.  You may want to make an informed decision on weather 2.0.0 or 2.0.1 would fit the NixOS project best.  I'm planning to make dual releases (niquests vs requests) for the rest of the 2.x-series and possibly change to httpx in 3.0.
