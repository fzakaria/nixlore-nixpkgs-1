From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross compilation onnxruntime
Date: Sun, 28 Apr 2024 11:18:23 +0000
Message-ID: <306042.c2081439132@nixpkgs.nixlore.dev>
In-Reply-To: <306042@nixpkgs.nixlore.dev>
References: <306042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306042#issuecomment-2081439132
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about explicitly adding host's `-I${numpy}/${python.sitePackages}/numpy/core/include/` (et cetera) to `NIX_CFLAGS_COMPILE`
