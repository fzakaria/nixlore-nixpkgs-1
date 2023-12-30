From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-wrapper: fix luaPath and luaCpath definitions
Date: Sat, 30 Dec 2023 21:38:05 +0000
Message-ID: <277408.c1872611599@nixpkgs.nixlore.dev>
In-Reply-To: <277408@nixpkgs.nixlore.dev>
References: <277408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277408#issuecomment-1872611599
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"lib" got renamed to "luaLib" (I guess to avoid clash with pkgs.lib) in another PR and this has slipped through ty.
