From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-rtoml: init 0.2
Date: Thu, 02 Nov 2023 18:13:12 +0000
Message-ID: <265067.c1791288088@nixpkgs.nixlore.dev>
In-Reply-To: <265067@nixpkgs.nixlore.dev>
References: <265067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265067#issuecomment-1791288088
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @teto , thanks for looking into it, toml-edit.lua has only parser, additionally I need a way to dump lua tables back to toml, I also saw [toml](https://github.com/NixOS/nixpkgs/blob/922a4d82c57d0a3b59031818d2cb7fbc3d04ad6e/pkgs/development/lua-modules/generated-packages.nix#L3101) which has all the functionality but it needs to be linked with libstdc++, which I don't like.
