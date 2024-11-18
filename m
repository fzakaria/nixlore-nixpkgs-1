From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.py3langid: pyproject, relax numpy
Date: Mon, 18 Nov 2024 13:11:27 +0000
Message-ID: <356865.c2483006900@nixpkgs.nixlore.dev>
In-Reply-To: <356865@nixpkgs.nixlore.dev>
References: <356865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356865#issuecomment-2483006900
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, true. Though perhaps it would make more sense to just use `numpy_2` here? I’m not sure what the conventions are. cc @mweinelt @natsukium

this is fine. see changelog. nothing changed other than swapping a setup.py to a pyproject.toml when they bumped to numpy 2.0 and python 3.8 is still at an old numpy. IIRC, bumping to a new numpy just means that the wheel can load either numpy 2 or numpy < 2.

https://github.com/adbar/py3langid/commits/master/
