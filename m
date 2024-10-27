From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-compass: 1.44.4 -> 1.45.0
Date: Sun, 27 Oct 2024 14:30:30 +0000
Message-ID: <351657.r2397565284@nixpkgs.nixlore.dev>
In-Reply-To: <351657@nixpkgs.nixlore.dev>
References: <351657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351657#pullrequestreview-2397565284
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Executing this fails with:
```
> /nix/store/4sjm96bcg8gjq8i1mk89fdi2i09s5h0f-mongodb-compass-1.44.5/bin/mongodb-compass --enable-features=UseOzonePlatform,WaylandWindowDecorations --ozone-platform=wayland
/nix/store/4sjm96bcg8gjq8i1mk89fdi2i09s5h0f-mongodb-compass-1.44.5/bin/mongodb-compass: error while loading shared libraries: /nix/store/s1xy0y33nb5hbdxryxw3v070gb9a3lz9-expat-2.6.3/lib/libexpat.so.1: file too short
```
