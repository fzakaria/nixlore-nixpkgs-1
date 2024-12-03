From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: init {types.attrsWith}
Date: Tue, 03 Dec 2024 00:38:54 +0000
Message-ID: <354738.c2513281076@nixpkgs.nixlore.dev>
In-Reply-To: <354738@nixpkgs.nixlore.dev>
References: <354738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354738#issuecomment-2513281076
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change seems like it broke one of the ofborg eval tests.
```
nix-build --arg pkgs 'import ./. {}' ./lib/tests/release.nix
```
https://gist.github.com/GrahamcOfBorg/7d1ce79b712e477612915ee9247188c8
