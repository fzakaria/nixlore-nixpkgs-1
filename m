From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:18:33 +0000
Message-ID: <418218.rc2159410437@nixpkgs.nixlore.dev>
In-Reply-To: <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.patch.014cdc943725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159410437
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -91,16 +82,11 @@ stdenv.mkDerivation (finalAttrs: {
>      cp ./packages/desktop-client/package.json $out/lib/actual/packages/desktop-client
>      cp -r packages/desktop-client/build $out/lib/actual/packages/desktop-client/build
>  
> -    # Re-create node_modules/ to contain just production packages required for
> -    # sync-server itself, using existing offline cache. This will also now build
> -    # binaries.

This comment might be slightly misplaced but I think it mainly regards the `yarn` invocation below. So still relevant, I think.
