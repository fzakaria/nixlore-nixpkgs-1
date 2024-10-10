From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pebble: 2.4.0 -> 2.6.0
Date: Thu, 10 Oct 2024 03:15:11 +0000
Message-ID: <331721.c2403853701@nixpkgs.nixlore.dev>
In-Reply-To: <331721@nixpkgs.nixlore.dev>
References: <331721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331721#issuecomment-2403853701
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did by:

* creating a temporary package `pebble32 = callPackage_i686 ../tools/admin/pebble { };` in `pkgs/top-level/all-packages.nix`
* successfully building that using `nix build .#pebble32`
* then successfully running `./result/bin/pebble --version`
* all of the above on one of the community builders

Does this suffice as testing it works on 32-bit now, @emilazy?
