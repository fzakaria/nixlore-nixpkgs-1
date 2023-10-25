From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 14:22:35 +0000
Message-ID: <263308.rc1371859456@nixpkgs.nixlore.dev>
In-Reply-To: <263308.rc1371785070@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.rc1371785070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371859456
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/plugins/nixos-modules-contrib.nix b/pkgs/applications/networking/cluster/nixops/plugins/nixos-modules-contrib.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  pythonImportsCheck = [ "nixos_modules_contrib" ];
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "https://github.com/nix-community/nixos-modules-contrib";
> +    license = licenses.lgpl3;
> +  };

empty maintainers if not imho
