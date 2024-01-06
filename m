From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eduvpn-client: init at 4.2.0
Date: Sat, 06 Jan 2024 12:51:44 +0000
Message-ID: <278944.rc1443751119@nixpkgs.nixlore.dev>
In-Reply-To: <278944.r1807438816@nixpkgs.nixlore.dev>
References: <278944@nixpkgs.nixlore.dev> <278944.r1807438816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278944#discussion_r1443751119
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22714,6 +22714,8 @@ with pkgs;
>  
>    libedit = callPackage ../development/libraries/libedit { };
>  
> +  libeduvpn-common = callPackage ../development/libraries/libeduvpn-common { };

did you try to also put this in pkgs by-name (I think it should also work there)
