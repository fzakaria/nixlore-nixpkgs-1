From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protozero: 1.7.1 -> 1.8.0
Date: Mon, 13 Jan 2025 19:48:07 +0000
Message-ID: <373459.c2588053593@nixpkgs.nixlore.dev>
In-Reply-To: <373459@nixpkgs.nixlore.dev>
References: <373459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373459#issuecomment-2588053593
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373459`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist

  :x: 1 package failed to build:

- nominatim

  :white_check_mark: 12 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- libosmium
- mapnik
- osm2pgsql
- osmium-tool
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
- protozero
- python312Packages.pyosmium
- python312Packages.pyosmium.dist

nominatim is broken on master as well.
