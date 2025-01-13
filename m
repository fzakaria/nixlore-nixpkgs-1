From: "emmertex" <emmertex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.123.0 -> 1.124.2
Date: Mon, 13 Jan 2025 04:17:24 +0000
Message-ID: <371942.c2586145512@nixpkgs.nixlore.dev>
In-Reply-To: <371942@nixpkgs.nixlore.dev>
References: <371942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371942#issuecomment-2586145512
X-GitHub-Login: emmertex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build issue with the latest 
Haven't found why yet. 

Updating from 1.123.0

----- 

Archive:  ./cities500.zip
  inflating: /nix/store/5k16d9lmzvx8plb66flyqb0dlv5mg8k4-immich-geodata/cities500.txt
error: hash mismatch in fixed-output derivation '/nix/store/qasqip2ixrhwxcl9i46f1v7v8kgli61s-immich-geodata.drv':
         specified: sha256-gCi0iFQplv4XizDi9DYEVekFFe46DM4X2YiPSe7ugR4=
            got:    sha256-5/3j3aN7DnrmRE1bfntx+FC4Fic3V2IvNn2BjffFNFc=
error: 1 dependencies of derivation '/nix/store/w7gwq8n61xvdbwr96vkcmlfikcmqn2jd-immich-1.124.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sck1jsm482kq3zaswinh5f0236hzf254-unit-immich-server.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/70vsi5way8zf0486mn7673znr09h5mbf-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/33db0whp7ac5xnyzz33m2sqn634qs1b2-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kslskvvz5qw8hxic6sqwkjfjh17f2gyg-nixos-system-nixserver0-25.05.git.c026c080f242.drv' failed to build

[nix-shell:~/nixpkgs]$ git stash
No local changes to save

[nix-shell:~/nixpkgs]$ git status
On branch immich
