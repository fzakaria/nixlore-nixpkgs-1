From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arandr, i3, zeal: set meta.mainProgram
Date: Fri, 08 Mar 2024 20:49:48 +0000
Message-ID: <294352.c1986397056@nixpkgs.nixlore.dev>
In-Reply-To: <294352@nixpkgs.nixlore.dev>
References: <294352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294352#issuecomment-1986397056
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:…/cache/nixpkgs-review/pr-294352]$ nix repl 
Welcome to Nix 2.18.1. Type :? for help.

nix-repl> pkgs = import ./nixpkgs {}

nix-repl> pkgs.lib.getExe pkgs.i3 
"/nix/store/4ndw6yi284mcz40iy8f12byvnzhpihv3-i3-4.23/bin/i3"

nix-repl> pkgs.lib.getExe pkgs.zeal
"/nix/store/xr03n4nqyc8xk65083g0rl6lc6ibh613-zeal-0.7.0/bin/zeal"

nix-repl> pkgs.lib.getExe pkgs.arandr
"/nix/store/q257siyha683vlppdbdcix9y9yql2s86-arandr-0.1.11/bin/arandr"
