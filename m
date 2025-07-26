From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glasgow: 0-unstable-2025-01-26 -> 0-unstable-2025-07-28
Date: Sat, 26 Jul 2025 11:13:22 +0000
Message-ID: <382355.c3121633702@nixpkgs.nixlore.dev>
In-Reply-To: <382355@nixpkgs.nixlore.dev>
References: <382355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382355#issuecomment-3121633702
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The software/glasgow/applet/video/rgb_input/test.py test was disabled,
> as it broke with #397611.

You must not do this. Any version of Yosys that crashes on this test is unsuitable for building Amaranth code, and shipping it will result in a broken Glasgow installation. Either roll back Yosys to 0.51, or upgrade Yosys to current HEAD.
