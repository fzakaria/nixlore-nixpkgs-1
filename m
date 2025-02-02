From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: 4.0.4 -> 4.0.5
Date: Sun, 02 Feb 2025 11:42:13 +0000
Message-ID: <378766.c2629359024@nixpkgs.nixlore.dev>
In-Reply-To: <378766@nixpkgs.nixlore.dev>
References: <378766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378766#issuecomment-2629359024
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378766`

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
```
mapnik> In file included from /tmp/nix-build-mapnik-4.0.5.drv-0/source/deps/mapbox/variant/include/mapbox/variant.hpp:8:
mapnik> /nix/store/icz7h6qd37drf5gi8512w3xi7cnfqzhq-libcxx-19.1.6-dev/include/c++/v1/string:820:42: error: implicit instantiation of undefined template 'std::char_traits<int>'
mapnik>   820 |   static_assert(is_same<_CharT, typename traits_type::char_type>::value,
mapnik>       |
```
