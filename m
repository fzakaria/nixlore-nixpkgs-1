From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2Packages.buildIdris: propagate idris libraries
Date: Wed, 06 Mar 2024 16:35:00 +0000
Message-ID: <293813.c1981285657@nixpkgs.nixlore.dev>
In-Reply-To: <293813@nixpkgs.nixlore.dev>
References: <293813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293813#issuecomment-1981285657
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per `nixpkgs-review`:
> Nothing to be built.

This makes sense because `buildIdris` is only used for `idris2Api` (no dependencies) and `idris2Lsp` (one direct dependency, no indirect dependencies). Essentially, I didn't break anything.

I checked that the resulting `IDRIS2_PACKAGE_PATH` on derivations was as expected in projects of mine where there _are_ indirect dependencies.
