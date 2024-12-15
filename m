From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.1.16 -> 3.1.18
Date: Sun, 15 Dec 2024 18:50:43 +0000
Message-ID: <364696.rc1885807642@nixpkgs.nixlore.dev>
In-Reply-To: <364696.patch.97a24017577f@nixpkgs.nixlore.dev>
References: <364696@nixpkgs.nixlore.dev> <364696.patch.97a24017577f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364696#discussion_r1885807642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -35,20 +35,20 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "siyuan";
> -  version = "3.1.13";
> +  version = "3.1.16-dev1";

Is the update to a dev version intended? probably not.
