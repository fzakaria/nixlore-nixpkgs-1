From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: fix hashes
Date: Thu, 15 Aug 2024 08:07:48 +0000
Message-ID: <333779.c2290858224@nixpkgs.nixlore.dev>
In-Reply-To: <333779@nixpkgs.nixlore.dev>
References: <333779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333779#issuecomment-2290858224
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucc that explains the change in the `src.hash`, but not the `knownRockspec.hash`.
The change in the rockspec's hash indicates that the author likely used `luarocks upload --force` to publish a correction.
Unfortunately, I don't know how (or if it's possible) to retrieve the previous rockspec from luarocks.org.

> Frankly I am a little disappointed 

While it's important to be vigilant about security, it's equally important to maintain a respectful and constructive discourse.
Assuming negligence without knowing the full context can be disheartening, especially when we're all *voluntarily* working toward the same goal.
