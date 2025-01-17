From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.netbox-interface-synchronization: init at 4.1.4
Date: Fri, 17 Jan 2025 08:57:34 +0000
Message-ID: <374138.rc1919771103@nixpkgs.nixlore.dev>
In-Reply-To: <374138.rc1917365003@nixpkgs.nixlore.dev>
References: <374138@nixpkgs.nixlore.dev> <374138.rc1917365003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374138#discussion_r1919771103
X-GitHub-Login: FliegendeWurst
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

Alright, in that case add a comment that there are no unit tests.
