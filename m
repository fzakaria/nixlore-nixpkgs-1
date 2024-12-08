From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphidget22: 1.20.20240909 -> 1.21.20241122
Date: Sun, 08 Dec 2024 15:00:39 +0000
Message-ID: <362437.rc1874900268@nixpkgs.nixlore.dev>
In-Reply-To: <362437.rc1873455771@nixpkgs.nixlore.dev>
References: <362437@nixpkgs.nixlore.dev> <362437.rc1873455771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362437#discussion_r1874900268
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libphidget22extra/package.nix b/pkgs/by-name/li/libphidget22extra/package.nix
> @@ -7,15 +7,15 @@
>    libphidget22,
>  }:
>  let
> -  version = "1.20.20240909";
> +  version = libphidget22.version;

> should we manually handle the version string like before?

Yes, but leave a comment on the side of the version number, reminding everyone to update these two together, as in `pkgs/development/libraries/grpc/default.nix`
