From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: use cmake flag instead of patch for catch2 source
Date: Wed, 25 Sep 2024 15:06:13 +0000
Message-ID: <343613.c2374363676@nixpkgs.nixlore.dev>
In-Reply-To: <343613@nixpkgs.nixlore.dev>
References: <343613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343613#issuecomment-2374363676
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343613` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist

  6 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mapnik
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
