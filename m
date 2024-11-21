From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teal-language-server: dev-1 -> 0.0.5.1
Date: Thu, 21 Nov 2024 22:41:13 +0000
Message-ID: <356677.c2492501715@nixpkgs.nixlore.dev>
In-Reply-To: <356677@nixpkgs.nixlore.dev>
References: <356677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356677#issuecomment-2492501715
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the answer. My experience with teal was not great and I've seen people trying to use it and give up. I am always curious how people use the ecosystem, it helps knowing if changes in the nix packages are going to affect users.

> I can also probably take a look at bumping luarocks, though the script for updating was broken for me the last time I checked, so it's a pain to update 😔

That would be about luarocks_bootstrap pkgs/development/tools/misc/luarocks/default.nix, which bypasses the plugins updater. I am not excited about dealing with all the teal changes so finding someone versed in teal and interested in contributing to nixpkgs would be the dream. But dont bother if you are not interested ;)
