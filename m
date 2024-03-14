From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Thu, 14 Mar 2024 09:10:27 +0000
Message-ID: <294824.r1936103151@nixpkgs.nixlore.dev>
In-Reply-To: <294824@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#pullrequestreview-1936103151
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> I must admit I left my computer compiling and went for a walk outside. But if I remember well it took 3 or 4 hours for me (on my old computer with i5-8250U).

Half a day later, it’s still compiling for me 😅
I’m on an (older) ThreadRipper, maybe it’s trying to build too much at once…

> Was the compile time shorter before ?

I think I’ve seen this before, so shouldn’t be a problem with this patch.

ofborg succeeded the build, so LGTM.
(The test failed but with a systemd service/acme error, so that issue is not caused by this patch.)

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
