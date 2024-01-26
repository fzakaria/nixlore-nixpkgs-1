From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Fri, 26 Jan 2024 23:06:40 +0000
Message-ID: <283860.rc1468226487@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1468223970@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1468223970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468226487
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +in stdenv.mkDerivation rec {
> +  pname = "moneydance";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = "https://infinitekind.com/stabledl/${version}/moneydance_linux_amd64.deb";
> +    inherit hash;
> +  };

(Don't forget to close the parenthesis on the other side)
