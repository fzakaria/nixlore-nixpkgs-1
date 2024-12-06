From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rygel: make gtk support optional
Date: Fri, 06 Dec 2024 16:21:55 +0000
Message-ID: <355937.rc1873653861@nixpkgs.nixlore.dev>
In-Reply-To: <355937.rc1873562948@nixpkgs.nixlore.dev>
References: <355937@nixpkgs.nixlore.dev> <355937.rc1873562948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355937#discussion_r1873653861
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
> @@ -76,11 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
>        gtk3

https://github.com/NixOS/nixpkgs/pull/362483
