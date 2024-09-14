From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeromq: enable curve support
Date: Sat, 14 Sep 2024 11:55:46 +0000
Message-ID: <338064.c2350964943@nixpkgs.nixlore.dev>
In-Reply-To: <338064@nixpkgs.nixlore.dev>
References: <338064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338064#issuecomment-2350964943
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WDYM?  Sometimes OfBorg times out on or fails to build a dependency, but that's not what happened here — it failed to build the exact package being tested, for reasons that are clearly an OOM or similar transient failure.
