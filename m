From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: luaPackages.lua-resty-openidc
Date: Wed, 28 Feb 2024 09:15:12 +0000
Message-ID: <291995.c1968546099@nixpkgs.nixlore.dev>
In-Reply-To: <291995@nixpkgs.nixlore.dev>
References: <291995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291995#issuecomment-1968546099
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't seem to be much interest in this package as I've seen it broken for a long time, dont hesitate to mark yourself as maintainer.
Ideally there would be a lua-resty-openidc that supports the new version. Do you know about the status of such project ?

> lua.pkgs.lua-resty-session_3 or similar? I can PR this if that's acceptable.

It would be the first in the lua package set (haskell does it a lot) but yes it's acceptable. Alternatively you can use your own .csv file with the nixpkgs script to maintain an out of tree lua overlay if that's more convenient for you https://nixos.org/manual/nixpkgs/stable/#developing-with-lua
