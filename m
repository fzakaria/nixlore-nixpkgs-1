From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.entropy: build with js backend
Date: Wed, 21 Aug 2024 14:32:12 +0000
Message-ID: <336209.c2302200353@nixpkgs.nixlore.dev>
In-Reply-To: <336209@nixpkgs.nixlore.dev>
References: <336209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336209#issuecomment-2302200353
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ideally, for cross-compiling, `entropy` would provide a `jsbits` for its `cbits`. This would also be more performant than the js code that emscripten will produce because it'll avoid all the glue code that is generated. Although I'm not sure how feasible that is for this package.
