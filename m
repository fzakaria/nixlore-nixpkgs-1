From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusc-sh: init at 1.0.2
Date: Mon, 16 Oct 2023 16:34:06 +0000
Message-ID: <261434.rc1360942120@nixpkgs.nixlore.dev>
In-Reply-To: <261434.rc1360923978@nixpkgs.nixlore.dev>
References: <261434@nixpkgs.nixlore.dev> <261434.rc1360923978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261434#discussion_r1360942120
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41218,6 +41218,8 @@ with pkgs;
>  
>    turtle-build = callPackage ../development/tools/build-managers/turtle-build { };
>  
> +  tusc-sh = callPackage ../applications/networking/tusc-sh { };

thanks for the tip, I wasn't aware of the by-name initiative, it's an interesting development.
