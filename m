From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Mon, 13 May 2024 12:02:31 +0000
Message-ID: <309886.rc1598357603@nixpkgs.nixlore.dev>
In-Reply-To: <309886.rc1598112485@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.rc1598112485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1598357603
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    .${targetPlatform.system} or (throw "${targetPlatform.system} is unsupported.");
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "bombsquad";
> +  version = "1.7.34";
> +  sourceRoot = ".";
> +  src = fetchurl {
> +    url = "https://files.ballistica.net/bombsquad/builds/${archive.name}_${finalAttrs.version}.tar.gz";

Oh Hi!! Thanks for packaging bombsquad for the AUR. I was inspired to build this nixpkg using your `PKGBUILD` as a reference only.

URL going bad is a fair issue. Lets wait for Eric to respond on the discussion. In case he doesn't we'll go ahead & just publish this as-is for now.

Btw, could you provide insights on how often you have to update the pkg version in your AUR build?
