From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:26:45 +0000
Message-ID: <345171.c2380886506@nixpkgs.nixlore.dev>
In-Reply-To: <345171@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#issuecomment-2380886506
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~xen-slim will use python 3.11 by default too, as it is based on xen and I don't override it here.~~ fixed.

python3Packages.xen will is pinned to whatever version this package set is pinned to (python311Packages set will have it built with python 3.11, python312Packages with python 3.12, python310 with python 3.10).

So, xen will be built for every supported python version here, and this is why I would like if we manage to build python package without building rest of xen.
