From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sat, 15 Jun 2024 14:56:37 +0000
Message-ID: <310617.c2169843347@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2169843347
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased to nixos-unstable and separated v1 and v2 to their own independent packages. The result is really simpler.

@bjornfor I added myself as co-maintainer to v1. Do you agree?

Other changes:
- added an update script to make updates easier/automated
- v2 uses `enablePython` parameter (I'll probably do the same with v1 - sorry for not doing it in one shot)
