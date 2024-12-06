From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rygel: make gtk support optional
Date: Fri, 06 Dec 2024 16:26:01 +0000
Message-ID: <355937.rc1873658986@nixpkgs.nixlore.dev>
In-Reply-To: <355937.rc1873560716@nixpkgs.nixlore.dev>
References: <355937@nixpkgs.nixlore.dev> <355937.rc1873560716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355937#discussion_r1873658986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
> @@ -76,11 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
>        gtk3
>        libmediaart
>        pipewire
> +      libX11

Could you please also add a comment linking to that next to the libx11 dependency?
