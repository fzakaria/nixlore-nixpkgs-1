From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mangohud: add option to disable nvidia support and x11Support
Date: Fri, 07 Mar 2025 01:56:40 +0000
Message-ID: <386505.c2705340783@nixpkgs.nixlore.dev>
In-Reply-To: <386505@nixpkgs.nixlore.dev>
References: <386505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386505#issuecomment-2705340783
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heart: Thanks @SuperSandro2000!

I also pushed some changes to include a `waylandSupport` option and split `gamescopeSupport` into `mangoappSupport` & `mangohudctlSupport`.

Building with `waylandSupport = false` fails on 0.8.0, but this was fixed with 0.8.1: https://github.com/flightlessmango/MangoHud/issues/1569. I decided to leave this PR based on 0.8.0 to make it easier to review my changes.
