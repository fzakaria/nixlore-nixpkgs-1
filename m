From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: rework fixup phase
Date: Sun, 14 Apr 2024 21:07:10 +0000
Message-ID: <303176.c2054184617@nixpkgs.nixlore.dev>
In-Reply-To: <303176@nixpkgs.nixlore.dev>
References: <303176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303176#issuecomment-2054184617
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hum I checked in pkgs/stdenv/generic/setup.sh and the standard phase does a lot of stuff, while the rest of the diff seems harmless, overriding the default one may have broken. I am on holiday, feel free to revert I will push something better later.
