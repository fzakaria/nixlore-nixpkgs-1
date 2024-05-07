From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.minari: init at 0.4.3
Date: Tue, 07 May 2024 15:08:10 +0000
Message-ID: <309833.rc1592654729@nixpkgs.nixlore.dev>
In-Reply-To: <309833.rc1592646096@nixpkgs.nixlore.dev>
References: <309833@nixpkgs.nixlore.dev> <309833.rc1592646096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309833#discussion_r1592654729
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31399,6 +31399,8 @@ with pkgs;
>  
>    manuskript = libsForQt5.callPackage ../applications/editors/manuskript { };
>  
> +  minari = python3Packages.toPythonApplication python3Packages.minari;

> Does running `nix run .#minari` works? If yes, then it's fine.

This was working without and still is.
