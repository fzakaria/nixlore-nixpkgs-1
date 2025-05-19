From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Mon, 19 May 2025 06:31:51 +0000
Message-ID: <374771.c2889778994@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2889778994
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suspect this has something to do with plasma. You seem to be loading adwaita theme onto libadwaita, which I remember wasn't a case for the app itself.
> 
> I do not have the Adwaita theme configured anywhere, and I don't think the compositor can cause "device has been lost" errors.

Not sure if this issue is something this package is causing. sounds more like upstream is causing it.
It seems like libadwaita is bundled in 0.7.3 and will be dropped in the future.

see here as well: https://github.com/ilya-zlobintsev/LACT/issues/526
