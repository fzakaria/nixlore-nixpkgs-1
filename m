From: "UARTman" <UARTman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Mon, 04 Dec 2023 18:36:06 +0000
Message-ID: <272092.rc1414330388@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1414271353@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1414271353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1414330388
X-GitHub-Login: UARTman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8974,6 +8974,8 @@ with pkgs;
>  
>    gtdialog = callPackage ../development/libraries/gtdialog { };
>  
> +  gtkclipblock = callPackage ../tools/misc/gtkclipblock { stdenv = gcc13Stdenv; };

It doesn't build with `stdenv` and `gcc12Stdenv`, so my hypothesis is that it requires some feature introduced in GCC 13 (though I haven't dug too deep into this).
