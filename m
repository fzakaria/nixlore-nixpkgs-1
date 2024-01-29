From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_{9,8}: fix build
Date: Mon, 29 Jan 2024 09:20:09 +0000
Message-ID: <284481.c1914277700@nixpkgs.nixlore.dev>
In-Reply-To: <284481@nixpkgs.nixlore.dev>
References: <284481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284481#issuecomment-1914277700
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc @infinisil for this `pkgs/by-name` error.

@chuangzhu Any idea how come the darwin builds fail now in CI, and they didn't fail in https://github.com/NixOS/nixpkgs/pull/284482 ?

On a different topic, I'm investigating locally if upstream issue https://github.com/gnuradio/gnuradio/issues/3801 is indeed fixed.
