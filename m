From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2024-08-07
Date: Fri, 09 Aug 2024 08:44:07 +0000
Message-ID: <333087.c2277459608@nixpkgs.nixlore.dev>
In-Reply-To: <333087@nixpkgs.nixlore.dev>
References: <333087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333087#issuecomment-2277459608
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `lua-rtoml` failure is likely caused by the `luarocks-build-rust-mlua` update.

I'm fine with marking it as broken on Darwin, but perhaps @lblasc has an idea how to fix it? 

No idea what's up with `rehex` on Darwin.
