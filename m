From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-cursor: cleanup, 1.0.0 -> 2.0.0
Date: Thu, 20 Nov 2025 23:51:12 +0000
Message-ID: <415064.c3560686324@nixpkgs.nixlore.dev>
In-Reply-To: <415064@nixpkgs.nixlore.dev>
References: <415064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415064#issuecomment-3560686324
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have anything against the rename, but am unsure wether it should be done.

I just thought it's fitting since the package now offers multiple choices. Besides, [`bibata-cursors`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/bi/bibata-cursors/package.nix) (also made by ful1e5) follows the same semantics.

> I wouldn't move clickgen to the top of the inputs as there is usually `{ lib, stdenv, fetchFromGitHub, ...}`. I'm not sure if there is a rule for that though.

I try to keep the imports sorted alphabetically, but add dividing categories to avoid issues like these. I could make the change, but it's just one dependency 😩
