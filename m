From: "joealsubash" <joealsubash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Thu, 05 Dec 2024 03:28:46 +0000
Message-ID: <357608.rc1870565995@nixpkgs.nixlore.dev>
In-Reply-To: <357608.rc1866337881@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.rc1866337881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1870565995
X-GitHub-Login: joealsubash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipbus-uhal/package.nix b/pkgs/by-name/ip/ipbus-uhal/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    python3
> +    python3.pkgs.distutils
> +  ];
> +  buildInputs = [
> +    boost
> +    pugixml
> +    python3.pkgs.distutils
> +    python3.pkgs.pybind11

got rid of.
