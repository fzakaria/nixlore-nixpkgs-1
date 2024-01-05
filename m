From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Fri, 05 Jan 2024 12:32:10 +0000
Message-ID: <272092.rc1442819268@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1414271353@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1414271353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1442819268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8974,6 +8974,8 @@ with pkgs;
>  
>    gtdialog = callPackage ../development/libraries/gtdialog { };
>  
> +  gtkclipblock = callPackage ../tools/misc/gtkclipblock { stdenv = gcc13Stdenv; };

With the next staging-next merge, this should become the default.
