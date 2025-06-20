From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:12:44 +0000
Message-ID: <418218.rc2159400786@nixpkgs.nixlore.dev>
In-Reply-To: <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159400786
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -9,47 +9,43 @@
> [...]
>      # tip at the time the update is performed.
>      rev = "207279d37dbefd555e1470cd1c5a840c469ca672";
>      hash = "sha256-oojADl5LaeO44+j4j/MpCs4c0Td4RwrBtqNB6ZEcELo=";
>    };
> -
>  in
>  stdenv.mkDerivation (finalAttrs: {
> -  srcs = [

Is there a reason for removing the multiple sources and instead directly using the translations? I'm not necessarily for keeping it just wondering if one of the two is preferred and why?
