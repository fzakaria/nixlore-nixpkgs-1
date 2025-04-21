From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xnd: cleanup, fix
Date: Mon, 21 Apr 2025 21:55:52 +0000
Message-ID: <400567.c2819580847@nixpkgs.nixlore.dev>
In-Reply-To: <400567@nixpkgs.nixlore.dev>
References: <400567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400567#issuecomment-2819580847
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here it says updating cython alone is enough to fix this: [aio-libs/aiohttp#7229](https://github.com/aio-libs/aiohttp/issues/7229).

Adding `cython` to `build-system` does not help... The version is `3.0.12` (released 2025-02-11) so I suppose that it is recent enough...
