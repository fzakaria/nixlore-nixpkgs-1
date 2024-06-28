From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Fri, 28 Jun 2024 17:14:43 +0000
Message-ID: <322521.c2197353029@nixpkgs.nixlore.dev>
In-Reply-To: <322521@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#issuecomment-2197353029
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i just noticed that the [spdx license identification tool](https://tools.spdx.org/app/check_license/) gives a lot of false results
e.g. any x11-like license that does not specifically say XFree86 or X Consortium is detected as X11-distribute-modifications-variant, even if the license doesn't have the "distribute modifications" added.
