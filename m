From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: 0.17.2 -> 0.18.0
Date: Wed, 03 Jan 2024 09:44:07 +0000
Message-ID: <276411.rc1440249318@nixpkgs.nixlore.dev>
In-Reply-To: <276411.rc1440080820@nixpkgs.nixlore.dev>
References: <276411@nixpkgs.nixlore.dev> <276411.rc1440080820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276411#discussion_r1440249318
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36965,10 +36965,6 @@ with pkgs;
>  
>    zita-njbridge = callPackage ../applications/audio/zita-njbridge { };
>  
> -  zola = callPackage ../applications/misc/zola {
> -    inherit (darwin.apple_sdk.frameworks) CoreServices;
> -  };
> -

Ah interesting! Thanks.
