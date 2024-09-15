From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: Fix AVIF/HEIC support
Date: Sun, 15 Sep 2024 18:06:47 +0000
Message-ID: <341914.rc1760210920@nixpkgs.nixlore.dev>
In-Reply-To: <341914.rc1760209975@nixpkgs.nixlore.dev>
References: <341914@nixpkgs.nixlore.dev> <341914.rc1760209975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341914#discussion_r1760210920
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -85,6 +94,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      gettext
>      makeWrapper
>      gtk-doc
> +    libxslt

I am not quite sure. When I applied my patch, it failed to build some menu XMLs without `xsltproc`
