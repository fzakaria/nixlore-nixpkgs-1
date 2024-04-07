From: "vpochapuis" <vpochapuis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sun, 07 Apr 2024 08:51:21 +0000
Message-ID: <301890.rc1554850314@nixpkgs.nixlore.dev>
In-Reply-To: <301890.rc1554811424@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev> <301890.rc1554811424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#discussion_r1554850314
X-GitHub-Login: vpochapuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ldproxy/package.nix b/pkgs/by-name/ld/ldproxy/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    udev
> +  ];
> +
> +  cargoSha256 = "sha256-dpdd4Yr92DrKeKrXx/OBkUQVo+bCNr+9VwXI7tvLAaU=";

Potentially fixed in 0cd4466c2521dbdc3f6d6da63416985877e4c403
