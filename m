From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312packages.bsddb3
Date: Wed, 01 May 2024 10:49:50 +0000
Message-ID: <308232.c2088282441@nixpkgs.nixlore.dev>
In-Reply-To: <308232@nixpkgs.nixlore.dev>
References: <308232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308232#issuecomment-2088282441
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If bsddb imports distutils, then it is not compatible with Python 3.12. This is something for upstream to solve, but is unlikely to happen:

> This library is deprecated. If you are running Python 3 >= 3.6, please upgrade to [berkeleydb](https://pypi.org/project/berkeleydb/) library. Check [details](https://www.jcea.es/programacion/pybsddb.htm).

https://pypi.org/project/bsddb3/
