From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Thu, 18 Apr 2024 16:36:57 +0000
Message-ID: <298561.rc1571071892@nixpkgs.nixlore.dev>
In-Reply-To: <298561@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#discussion_r1571071892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/libtiff_and_tools.nix b/pkgs/development/libraries/libtiff/libtiff_and_tools.nix
> @@ -0,0 +1,73 @@
> [...]
> +# restore tools dropped by original libtiff in version 4.6.0.
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libtiff";
> +  version = "4.6.0t";
> +
> +  src = fetchzip {
> +    url = "http://www.libtiff.org/downloads/tiff-${finalAttrs.version}.tar.xz";

Shame on them that they still don't support https
