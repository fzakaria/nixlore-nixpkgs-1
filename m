From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.50.2 -> 1.52.0
Date: Sat, 01 Mar 2025 12:52:11 +0000
Message-ID: <386037.rc1976403101@nixpkgs.nixlore.dev>
In-Reply-To: <386037.patch.c069bd588d9a@nixpkgs.nixlore.dev>
References: <386037@nixpkgs.nixlore.dev> <386037.patch.c069bd588d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386037#discussion_r1976403101
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # DHCP clients
>      "-Ddhcpcd=${dhcpcd}/bin/dhcpcd"
> -    "-Ddhcpcanon=no"
> +    #"-Ddhcpcanon=no" option does not exists anymore?

Please just drop it, the feature has been removed.
