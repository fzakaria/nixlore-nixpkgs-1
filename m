From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tribler: 7.11.0 -> 7.13.0
Date: Thu, 30 Nov 2023 13:16:05 +0000
Message-ID: <270350.rc1410658086@nixpkgs.nixlore.dev>
In-Reply-To: <270350.rc1408130185@nixpkgs.nixlore.dev>
References: <270350@nixpkgs.nixlore.dev> <270350.rc1408130185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270350#discussion_r1410658086
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tribler/default.nix b/pkgs/applications/networking/p2p/tribler/default.nix
> @@ -31,38 +35,49 @@ stdenv.mkDerivation rec {
> [...]
>      service-identity
> -    twisted
>      yappi
> -    pydantic
> -    anyio
> +    yarl
> +    bitarray
> +    (pyipv8.overrideAttrs (p: rec {

yes that's it. python packages should always use the latest i think.
