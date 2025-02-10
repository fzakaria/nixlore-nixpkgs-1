From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantum-espresso: 7.2 -> 7.4
Date: Mon, 10 Feb 2025 11:01:02 +0000
Message-ID: <366821.rc1948844504@nixpkgs.nixlore.dev>
In-Reply-To: <366821.patch.baf9539e1722@nixpkgs.nixlore.dev>
References: <366821@nixpkgs.nixlore.dev> <366821.patch.baf9539e1722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366821#discussion_r1948844504
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
> @@ -77,6 +77,10 @@ stdenv.mkDerivation rec {
>        --replace 'libdir="''${prefix}/@CMAKE_INSTALL_LIBDIR@"' 'libdir="@CMAKE_INSTALL_FULL_LIBDIR@"'
>    '';
>  
> +  patches = [

Please leave a comment why this patch is required. :)
