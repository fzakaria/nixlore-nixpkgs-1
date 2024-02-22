From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Thu, 22 Feb 2024 22:47:46 +0000
Message-ID: <290715.c1960461517@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-1960461517
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this could be a near drop-in replacement for methods used in [geph](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/geph/default.nix#L63), [kiwitalk](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ki/kiwitalk/package.nix#L37), [pot](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/pot/default.nix#L43), [vesktop](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ve/vesktop/package.nix#L38), and [youtube-music](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/audio/youtube-music/default.nix#L32)

edit: can also be used in [gitbutler](https://github.com/NixOS/nixpkgs/pull/289664) and [modrinth-app](https://github.com/NixOS/nixpkgs/pull/289149)
