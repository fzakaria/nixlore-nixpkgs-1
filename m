From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protozero: 1.7.1 -> 1.8.0
Date: Mon, 13 Jan 2025 19:51:05 +0000
Message-ID: <373459.c2588058850@nixpkgs.nixlore.dev>
In-Reply-To: <373459@nixpkgs.nixlore.dev>
References: <373459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373459#issuecomment-2588058850
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373459`

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist

  :x: 5 packages failed to build:

- mapnik
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc

  :white_check_mark: 7 packages built:

- libosmium
- nominatim
- osm2pgsql
- osmium-tool
- protozero
- python312Packages.pyosmium
- python312Packages.pyosmium.dist

mapnik and Tirex are broken on master as well.
