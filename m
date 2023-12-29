From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Fri, 29 Dec 2023 04:59:42 +0000
Message-ID: <276997.rc1437986339@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1437986339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "4.6.0";
> +  src = fetchzip {
> +    url = "https://downloads.maltego.com/maltego-v4/linux/Maltego.v${version}.linux.zip";
> +    hash = "sha256-q+1RYToZtBxAIDSiUWf3i/3GBBDwh6NWteHiK4VM1HY=";
> +  };
> +
> +  preConfigure = ''
> +      for awks in bin/maltego; do

We dont need a loop for one fild
