From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eduvpn-client: init at 4.2.0
Date: Sat, 06 Jan 2024 15:03:20 +0000
Message-ID: <278944.rc1443782203@nixpkgs.nixlore.dev>
In-Reply-To: <278944.rc1443751119@nixpkgs.nixlore.dev>
References: <278944@nixpkgs.nixlore.dev> <278944.rc1443751119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278944#discussion_r1443782203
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

I just tried and you can simply move this `pkgs/development/libraries/libeduvpn-common/default.nix -> pkgs/by-name/li/libeduvpn-common/package.nix` and remove the appropriate line in `pkgs/top-level/all-packages.nix`
