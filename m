From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valhalla: upstream fix for `gcc-13` build
Date: Sun, 07 Jan 2024 13:16:35 +0000
Message-ID: <279330.c1880057634@nixpkgs.nixlore.dev>
In-Reply-To: <279330@nixpkgs.nixlore.dev>
References: <279330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279330#issuecomment-1880057634
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% sure, but shouldn't a minor change target master? I assume the patch should be harmless if it lands on master while master still builds with gcc-12, and then when master gets merged into staging-next, the build will be fixed on staging-next. I don't know ¯\\\_(ツ)\_/¯.

I tested that this works fine with osmscout-server when cherry-picked onto master, but was unable to build osmscout-server on staging-next due to libosmscout failing to build.
