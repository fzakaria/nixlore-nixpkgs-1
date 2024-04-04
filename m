From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] treewide: replace dead & redirect urls with live ones
Date: Thu, 04 Apr 2024 06:21:54 +0000
Message-ID: <298443.rc1550993827@nixpkgs.nixlore.dev>
In-Reply-To: <298443.patch.c183d72ae0df@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev> <298443.patch.c183d72ae0df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443#discussion_r1550993827
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/chocolate-doom/default.nix b/pkgs/games/doom-ports/chocolate-doom/default.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    meta = {
> -    homepage = "http://chocolate-doom.org/";
> +    homepage = "https://www.chocolate-doom.org/wiki/index.php/Chocolate_Doom";

```suggestion
    homepage = "https://www.chocolate-doom.org";
```

That seems enough and will redirect to the wiki page. Less likely to break in the future.
