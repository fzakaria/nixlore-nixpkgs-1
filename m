From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayqt: init at 0.2.0
Date: Tue, 06 Feb 2024 08:38:58 +0000
Message-ID: <263965.rc1479399057@nixpkgs.nixlore.dev>
In-Reply-To: <263965.patch.1fb9ffecd447@nixpkgs.nixlore.dev>
References: <263965@nixpkgs.nixlore.dev> <263965.patch.1fb9ffecd447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263965#discussion_r1479399057
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -90,6 +90,8 @@ makeScopeWithSplicing' {
>  
>    waylib = callPackage ../development/libraries/waylib { };
>  
> +  wayqt = callPackage ../development/libraries/wayqt { };

Only noticed this now but, following RFC140, new packages should go to by-name:

https://github.com/NixOS/rfcs/pull/140

Other than that, LGTM
