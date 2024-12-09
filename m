From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Mon, 09 Dec 2024 21:29:09 +0000
Message-ID: <341239.rc1876783481@nixpkgs.nixlore.dev>
In-Reply-To: <341239.rc1825568494@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.rc1825568494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1876783481
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cmake,
> +  fetchFromGitHub,
> +  lib,
> +  ninja,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation rec {

There is no hard requirement on using finalAttrs over rec. Do as you wish.
