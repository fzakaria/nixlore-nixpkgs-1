From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flaresolverr package and module do not work
Date: Thu, 28 Nov 2024 16:03:44 +0000
Message-ID: <332776.c2506433253@nixpkgs.nixlore.dev>
In-Reply-To: <332776@nixpkgs.nixlore.dev>
References: <332776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332776#issuecomment-2506433253
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a NUR package that works: https://github.com/nix-community/nur-combined/blob/master/repos/xddxdd/pkgs/uncategorized/flaresolverr-21hsmw/default.nix#L63.

`flaresolverr.package = pkgs.nur.repos.xddxdd.flaresolverr-21hsmw;`
