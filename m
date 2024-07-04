From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vnote: 3.17.0 -> 3.18.0
Date: Thu, 04 Jul 2024 11:13:04 +0000
Message-ID: <324100.rc1665555097@nixpkgs.nixlore.dev>
In-Reply-To: <324100.patch.6f3c3f0f2511@nixpkgs.nixlore.dev>
References: <324100@nixpkgs.nixlore.dev> <324100.patch.6f3c3f0f2511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324100#discussion_r1665555097
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39861,7 +39861,7 @@ with pkgs;
>      buildGoModule = buildGo122Module;
>    };
>  
> -  vnote = libsForQt5.callPackage ../applications/office/vnote { };
> +  vnote = qt6Packages.callPackage ../applications/office/vnote { };

A nice time for migrate this to by-name and get rid of qt6Packages.
