From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 15:56:34 +0000
Message-ID: <350817.rc1815292694@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814126411@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815292694
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -59,6 +91,5 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = lib.licenses.gpl2;
>      maintainers = with lib.maintainers; [ AndersonTorres greg ];
> -    platforms = lib.platforms.unix;

`all` is not a synonym of `unix ++ windows`.
