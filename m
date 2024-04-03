From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.sqlite: fix build
Date: Wed, 03 Apr 2024 08:29:18 +0000
Message-ID: <301036.c2033903421@nixpkgs.nixlore.dev>
In-Reply-To: <301036@nixpkgs.nixlore.dev>
References: <301036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301036#issuecomment-2033903421
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 301036` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lua54Packages.sqlite

  4 packages failed to build:

- lua51Packages.sqlite
- luaPackages.sqlite (lua52Packages.sqlite)
- lua53Packages.sqlite
- luajitPackages.sqlite

  10 packages built:

- lua51Packages.ldbus
- lua51Packages.luv
- luaPackages.ldbus (lua52Packages.ldbus)
- luaPackages.luv (lua52Packages.luv)
- lua53Packages.ldbus
- lua53Packages.luv
- lua54Packages.ldbus
- lua54Packages.luv
- luajitPackages.ldbus
- luajitPackages.luv
