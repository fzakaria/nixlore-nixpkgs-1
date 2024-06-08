From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.matplotlib: 3.8.4 -> 3.9.0
Date: Sat, 08 Jun 2024 21:41:06 +0000
Message-ID: <316041.c2156195660@nixpkgs.nixlore.dev>
In-Reply-To: <316041@nixpkgs.nixlore.dev>
References: <316041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316041#issuecomment-2156195660
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I managed to fix [the mentioned compilation issue](https://discourse.matplotlib.org/t/trouble-setting-up-a-development-environment-and-running-tests-on-nixos/24471). Besides that, instead of enabling tests by default, I decided to put a `passthru.tests.withOutdatedFreetype` derivation that will use the same freetype that upstream used to generate the original images they compare bit by bit..

I plan to put submit a version of this PR to `staging-next` or `staging` after CI is green here.
