From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune3d: init at 1.0.0
Date: Wed, 24 Jan 2024 20:11:48 +0000
Message-ID: <276931.rc1465485545@nixpkgs.nixlore.dev>
In-Reply-To: <276931.rc1465419122@nixpkgs.nixlore.dev>
References: <276931@nixpkgs.nixlore.dev> <276931.rc1465419122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276931#discussion_r1465485545
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dune3d/package.nix b/pkgs/by-name/du/dune3d/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  env.CASROOT = opencascade-occt;
> +
> +  meta = with lib; {
> +    description = "3D CAD application";
> +    homepage = "https://dune3d.org";
> +      license = licenses.gpl3Plus;

Switching from work-layout (de) to home-layout (us) hiccup, sorry.
