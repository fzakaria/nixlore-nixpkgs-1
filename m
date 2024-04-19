From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkjson: init at 0.4.0
Date: Fri, 19 Apr 2024 13:20:25 +0000
Message-ID: <305068.c2066572463@nixpkgs.nixlore.dev>
In-Reply-To: <305068@nixpkgs.nixlore.dev>
References: <305068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305068#issuecomment-2066572463
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably even better to just have a `package.nix` (in by name) with `{ haskellPackages }: haskellPackages.callPackage ./generated.nix { }` with `generated.nix` being the output of `cabal2nix`. `package.nix` can also add extra overrides of course.
