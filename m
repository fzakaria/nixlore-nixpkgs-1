From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 18:08:58 +0000
Message-ID: <418218.rc2159470363@nixpkgs.nixlore.dev>
In-Reply-To: <418218.rc2159410437@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.rc2159410437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159470363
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

Is it? I don't think it is that self explanatory that `workspace focus` builds binaries, especially for people like me that only come into contact with yarn when packaging things for nixpkgs.
