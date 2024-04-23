From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-resty-core: 0.1.24 -> 0.1.28
Date: Tue, 23 Apr 2024 13:18:31 +0000
Message-ID: <306093.c2072304041@nixpkgs.nixlore.dev>
In-Reply-To: <306093@nixpkgs.nixlore.dev>
References: <306093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306093#issuecomment-2072304041
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can they publish to luarocks ? is it https://luarocks.org/modules/avlubimov/lua-resty-core this way it can get updated with the generated set (after my next PR the updater is now robust, just slow, that's the next improvement).
See a guide to automate it from github https://github.com/nvim-neorocks/sample-luarocks-plugin

For this time ok as a manual package.
