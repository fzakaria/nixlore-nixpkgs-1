From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Request to Added temp-throttle package
Date: Sat, 27 Apr 2024 15:53:25 +0000
Message-ID: <307074.rc1581850597@nixpkgs.nixlore.dev>
In-Reply-To: <307074.patch.2f70fa29413c@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev> <307074.patch.2f70fa29413c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074#discussion_r1581850597
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +let
> +  version = "3.01";
> +in
> +stdenv.mkDerivation {

Please follow this attribute ordering: `pname`, `version`, `src`, `installPhase`, `meta`.

See https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md

You can use `nipkgs-hammer` tool to check it.
