From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luv: 1.44.2-1 -> 1.48.0-2
Date: Thu, 23 May 2024 18:49:26 +0000
Message-ID: <312959.c2127822739@nixpkgs.nixlore.dev>
In-Reply-To: <312959@nixpkgs.nixlore.dev>
References: <312959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312959#issuecomment-2127822739
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream neovim is built with 1.48.0. Anyone knows why luv is pinned to 1.44.2 here?

This is the luarocks package.
Neovim is built with [libuv, which is pinned to 1.48.0](https://github.com/NixOS/nixpkgs/blob/d836a3e678084140b951392a4e2d76f92cd97ff1/pkgs/development/libraries/libuv/default.nix#L25).
