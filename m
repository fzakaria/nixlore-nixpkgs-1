From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: fix (system) libffi header discovery
Date: Wed, 02 Jul 2025 16:18:09 +0000
Message-ID: <421477.c3028471626@nixpkgs.nixlore.dev>
In-Reply-To: <421477@nixpkgs.nixlore.dev>
References: <421477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421477#issuecomment-3028471626
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `pkgsStatic.haskell.packages.native-bignum.ghc94.postgrest` on aarch64-darwin *almost* works!

```
Building library for postgrest-13.0.4..
[ 1 of 47] Compiling Paths_postgrest  ( dist/build/autogen/Paths_postgrest.hs, dist/build/Paths_postgrest.o )
[ 2 of 47] Compiling PostgREST.Auth.Types ( src/PostgREST/Auth/Types.hs, dist/build/PostgREST/Auth/Types.o )
[ 3 of 47] Compiling PostgREST.Config.JSPath ( src/PostgREST/Config/JSPath.hs, dist/build/PostgREST/Config/JSPath.o )
[ 4 of 47] Compiling PostgREST.Config.PgVersion ( src/PostgREST/Config/PgVersion.hs, dist/build/PostgREST/Config/PgVersion.o )
[ 5 of 47] Compiling PostgREST.Config.Database ( src/PostgREST/Config/Database.hs, dist/build/PostgREST/Config/Database.o )
/nix/store/8rxrkp0f1d8563nkmdz6dswffsbk1f8m-stdenv-darwin/setup: line 1771: 68228 Segmentation fault: 11  ./Setup build
```

I certainly have never made it actually *into* the static PostgREST build on darwin. Even though I haven't fully made it, yet, this is :rocket:!
