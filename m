From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Thu, 16 May 2024 09:49:57 +0000
Message-ID: <295447.rc1603019814@nixpkgs.nixlore.dev>
In-Reply-To: <295447.rc1602877893@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev> <295447.rc1602877893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1603019814
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -17,12 +17,15 @@ appimageTools.wrapAppImage rec {
>      # Workaround for https://github.com/Dygmalab/Bazecor/issues/370
>      postExtract = ''
>        substituteInPlace \
> -        $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
> -        --replace \
> +        $out/usr/lib/${pname}/resources/app/.webpack/main/index.js \

I see no harm in doing so. Please reference a contributing guideline where this is discouraged if so.
