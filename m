From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-interface-synchronization: init at 4.1.4
Date: Thu, 16 Jan 2025 17:06:54 +0000
Message-ID: <374138.rc1918909479@nixpkgs.nixlore.dev>
In-Reply-To: <374138.rc1917365003@nixpkgs.nixlore.dev>
References: <374138@nixpkgs.nixlore.dev> <374138.rc1917365003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374138#discussion_r1918909479
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix b/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "netbox-interface-synchronization";
> +    rev = version;
> +    hash = "sha256-ikorJa5kCaVfxXsr8PSzuBME3PUc+UM+VDcq82WtDVs=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeCheckInputs = [ netbox ];

I thought this would be required by python imports check, ~~but it's not~~.
