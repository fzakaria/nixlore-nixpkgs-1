From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix test failure introduced in #420352
Date: Fri, 27 Jun 2025 12:03:44 +0000
Message-ID: <420495.c3012782870@nixpkgs.nixlore.dev>
In-Reply-To: <420495@nixpkgs.nixlore.dev>
References: <420495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420495#issuecomment-3012782870
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> github:NixOS/nixpkgs/31d8e6535b6b8c86629f3f02583fecf129e1618b
> 
> ```
> debug: nixos_rebuild.process: captured output with stdout='/nix/store/zylc3x03m7r0sljs4h7vz36m5b4ah5j1-nixos-rebuild-ng-0.0.0\n', stderr=None
> debug: nixos_rebuild: detected newer version of script, re-exec'ing, current=/nix/store/wpm7irxv9jc3x6mjraz9yhzbjz6lz7zd-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild, new=/nix/store/zylc3x03m7r0sljs4h7vz36m5b4ah5j1-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild
> ```
> 
> 🤔

This is expected.
