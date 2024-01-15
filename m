From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoconf: 2.71 -> 2.72
Date: Mon, 15 Jan 2024 12:39:35 +0000
Message-ID: <276343.rc1452328432@nixpkgs.nixlore.dev>
In-Reply-To: <276343.rc1451616677@nixpkgs.nixlore.dev>
References: <276343@nixpkgs.nixlore.dev> <276343.rc1451616677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276343#discussion_r1452328432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/2.71.nix b/pkgs/development/tools/misc/autoconf/2.71.nix
> @@ -0,0 +1,69 @@
> +{ lib, stdenv, fetchurl, m4, perl, texinfo }:

I mean we can keep it like this, no strong feelings on my side.
