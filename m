From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.lz4-frame-conduit: Fix test by adding lz4 binary
Date: Sun, 25 May 2025 12:57:35 +0000
Message-ID: <410785.rc2106194510@nixpkgs.nixlore.dev>
In-Reply-To: <410785.r2866836521@nixpkgs.nixlore.dev>
References: <410785@nixpkgs.nixlore.dev> <410785.r2866836521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410785#discussion_r2106194510
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -682,6 +682,8 @@ self: super:
>  
>    matterhorn = doJailbreak super.matterhorn;
>  
> +  lz4-frame-conduit = addTestToolDepends [ pkgs.lz4 ] super.lz4-frame-conduit;
> +

Permanent overrides like this belong into configuration-nix.nix
