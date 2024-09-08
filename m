From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.yarl: 1.9.4 -> 1.13.1, python312Packages.aiohttp: 3.10.5 -> 3.10.7, python312Packages.aiohappyeyeballs: 2.3.6 -> 2.4.2
Date: Sun, 08 Sep 2024 03:47:17 +0000
Message-ID: <339112.c2336533494@nixpkgs.nixlore.dev>
In-Reply-To: <339112@nixpkgs.nixlore.dev>
References: <339112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339112#issuecomment-2336533494
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need https://github.com/aio-libs/aiohttp/pull/8898 to land in our version of aiohttp, which was backported to aiohttp 3.10 in https://github.com/aio-libs/aiohttp/commit/b8f1b1272fe04dad41a3807199f8e1331301c7b1.
