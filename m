From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 20:12:15 +0000
Message-ID: <286822.c1981702098@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1981702098
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why are we even patching LUA_PATH_DEFAULT via luaconf.h? to remove the `/usr/...` prefixes?

luajit explicitly says that patching `luaconf.h` shouldn't be needed, yet we do it anyways.
