From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l-utils: fix build for musl
Date: Mon, 07 Jul 2025 18:45:17 +0000
Message-ID: <422973.r2994957717@nixpkgs.nixlore.dev>
In-Reply-To: <422973@nixpkgs.nixlore.dev>
References: <422973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422973#pullrequestreview-2994957717
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for breaking the musl build.  muls is not really on my radar.

I tested this, after cherry-picking the commit onto https://github.com/NixOS/nixpkgs/tree/e13c3c3628760473f7cf72d87e13e7f3c5a6f7e9 :

* `pkgsMuls.v4l-utils` builds fine.
* `dvbv5-zap` (from that musl build) is able to tune and record a DVB-S2 channel with my DVB hardware.

While I can't test much more, this looks good and reasonable to me.

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
