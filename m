From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.netbox-plugin-prometheus-sd: init at 1.1.1
Date: Thu, 07 Nov 2024 10:16:55 +0000
Message-ID: <307786.rc1832418769@nixpkgs.nixlore.dev>
In-Reply-To: <307786.patch.d69c5a4ad3d5@nixpkgs.nixlore.dev>
References: <307786@nixpkgs.nixlore.dev> <307786.patch.d69c5a4ad3d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307786#discussion_r1832418769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix b/pkgs/development/python-modules/netbox-plugin-prometheus-sd/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-vKYtfTR5BVm31ibeJwdwumVO0SoXRF07gdFS+zehc9Y=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  checkInputs = [

That should be now nativeCheckInputs
