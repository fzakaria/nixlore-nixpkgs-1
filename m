From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-jwt: unbreak build
Date: Sat, 01 Jun 2024 15:09:09 +0000
Message-ID: <314863.c2143481041@nixpkgs.nixlore.dev>
In-Reply-To: <314863@nixpkgs.nixlore.dev>
References: <314863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314863#issuecomment-2143481041
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

luarocks-nix started using nurl in its last update and we disabled submodules by default without a way to pass it back. Ideally nurl would have a `--submodule=auto` flag see  https://github.com/nix-community/nurl/issues/338 .
Is anyone interested in becoming maintainer for this package ?
