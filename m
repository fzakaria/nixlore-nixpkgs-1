From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: 5.39.0 -> 5.46.0
Date: Tue, 25 Mar 2025 08:08:05 +0000
Message-ID: <388179.c2750416851@nixpkgs.nixlore.dev>
In-Reply-To: <388179@nixpkgs.nixlore.dev>
References: <388179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388179#issuecomment-2750416851
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, there has been a change in version hash. Again:
```sh
error: hash mismatch in fixed-output derivation '/nix/store/1d269c9c0sysz8iksxb1yhlar244b6s6-source.drv':
         specified: sha256-I1vUHKMeOqk9He4U+6rgfDjkzDbiKcyoAm5AJgHThso=
            got:    sha256-xNv2MdGHHGbQMxjwFdfWVdr0xXCxPqX8EnnFD0uVqsA=
error: 1 dependencies of derivation '/nix/store/x44bggbi9jqcn9qjqpw500bfgz88sawv-yandex-music-5.42.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m5fr9la7v0021wm10bl5pgcp997fbmpv-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/388179

--------- Report for 'x86_64-linux' ---------
1 package failed to build:
yandex-music

error: build log of '/nix/store/x44bggbi9jqcn9qjqpw500bfgz88sawv-yandex-music-5.42.0.drv^*' is not available
error: build log of '/nix/store/qd8w8cncikb1kslfvcbsvhwmysqca2dm-yandex-music-5.42.0' is not available
```
