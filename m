From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: 4.0.4 -> 4.0.5
Date: Mon, 03 Feb 2025 08:48:14 +0000
Message-ID: <378766.c2630311500@nixpkgs.nixlore.dev>
In-Reply-To: <378766@nixpkgs.nixlore.dev>
References: <378766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378766#issuecomment-2630311500
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 378766`
>
> ### `x86_64-darwin`
> ⏩ 4 packages marked as broken and skipped:
> ❌ 5 packages failed to build:
> ```
> mapnik> In file included from /tmp/nix-build-mapnik-4.0.5.drv-0/source/deps/mapbox/variant/include/mapbox/variant.hpp:8:
> mapnik> /nix/store/icz7h6qd37drf5gi8512w3xi7cnfqzhq-libcxx-19.1.6-dev/include/c++/v1/string:820:42: error: implicit instantiation of undefined template 'std::char_traits<int>'
> mapnik>   820 |   static_assert(is_same<_CharT, typename traits_type::char_type>::value,
> mapnik>       |
> ```
mapnik is failing on Darwin since December 2024

* https://hydra.nixos.org/job/nixpkgs/trunk/mapnik.x86_64-darwin/all
* https://hydra.nixos.org/job/nixpkgs/trunk/mapnik.aarch64-darwin/all
