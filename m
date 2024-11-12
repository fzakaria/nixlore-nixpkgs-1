From: "keatonhasse" <keatonhasse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: 1.9.2 -> 2.0.1
Date: Tue, 12 Nov 2024 20:29:42 +0000
Message-ID: <352533.rc1838732374@nixpkgs.nixlore.dev>
In-Reply-To: <352533.rc1838369600@nixpkgs.nixlore.dev>
References: <352533@nixpkgs.nixlore.dev> <352533.rc1838369600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352533#discussion_r1838732374
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -1,96 +1,89 @@
> [...]
> -      --add-flags "$out/libexec/jellyseerr/deps/jellyseerr/dist/index.js" \
> +      --add-flags "$out/libexec/dist/index.js" \
>        --set NODE_ENV production
>    '';
>  
>    doDist = false;
>  
>    passthru.updateScript = ./update.sh;

I was messing with it previously but could not figure out how to get the pnpmDeps hash, I will take a look at it again and see if I can get it working.
