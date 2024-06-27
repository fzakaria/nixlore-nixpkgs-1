From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minecraft-server, papermc: restore darwin support
Date: Thu, 27 Jun 2024 16:03:11 +0000
Message-ID: <322654.rc1657406057@nixpkgs.nixlore.dev>
In-Reply-To: <322654.rc1656993011@nixpkgs.nixlore.dev>
References: <322654@nixpkgs.nixlore.dev> <322654.rc1656993011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322654#discussion_r1657406057
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft-servers/derivation.nix b/pkgs/games/minecraft-servers/derivation.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation {
>  
>      makeWrapper ${lib.getExe jre_headless} $out/bin/minecraft-server \
>        --append-flags "-jar $out/lib/minecraft/server.jar nogui" \

I think it is fine as long as there is a new line below

```
❯ bat example
───────┬────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: example
───────┼────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ echo \
   2   │   true \
   3   │   true \
   4   │
   5   │   true
───────┴────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

❯ ./example
true true
```
