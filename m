From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: use cmake flag instead of patch for catch2 source
Date: Wed, 25 Sep 2024 03:42:08 +0000
Message-ID: <343613.c2372847882@nixpkgs.nixlore.dev>
In-Reply-To: <343613@nixpkgs.nixlore.dev>
References: <343613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343613#issuecomment-2372847882
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343613` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist

  5 packages built:

- mapnik
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc

`python-mapnik` is [already failing for trunk](https://hydra.nixos.org/build/272576986/nixlog/4) builds so those results look good.
