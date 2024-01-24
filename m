From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.3 -> 1.3.1
Date: Wed, 24 Jan 2024 16:44:14 +0000
Message-ID: <283179.r1841885627@nixpkgs.nixlore.dev>
In-Reply-To: <283179@nixpkgs.nixlore.dev>
References: <283179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283179#pullrequestreview-1841885627
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably want to remove the minizip patch in `pkgs/development/libraries/minizip/default.nix` as it is going to conflict with zlib 1.3.1 src.
