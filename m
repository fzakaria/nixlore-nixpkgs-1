From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] your_spotify: fix broken symlinks
Date: Wed, 23 Apr 2025 11:16:45 +0000
Message-ID: <382320.rc2055827888@nixpkgs.nixlore.dev>
In-Reply-To: <382320.rc2055823781@nixpkgs.nixlore.dev>
References: <382320@nixpkgs.nixlore.dev> <382320.rc2055823781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382320#discussion_r2055827888
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      mkdir -p $out/share/your_spotify
>      cp -r node_modules $out/share/your_spotify/node_modules
> -    cp -r ./apps/server/{lib,package.json} $out

misclick. Should stop trying to fix things while distracted. Thx.
