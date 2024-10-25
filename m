From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disnix-web-service: rename from DisnixWebService
Date: Fri, 25 Oct 2024 17:24:53 +0000
Message-ID: <320264.rc1817086572@nixpkgs.nixlore.dev>
In-Reply-To: <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
References: <320264@nixpkgs.nixlore.dev> <320264.patch.46a43b3dc448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320264#discussion_r1817086572
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disnix-web-service/package.nix b/pkgs/by-name/di/disnix-web-service/package.nix
> @@ -28,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    env = {
>      PREFIX = "\${env.out}";

I think we should prefer using `${placeholder "out"}` here, though I might be wrong, in which case you may dismiss.
