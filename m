From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlmi-auth: init at 1.0.1
Date: Fri, 26 Jan 2024 13:57:37 +0000
Message-ID: <283964.rc1467684792@nixpkgs.nixlore.dev>
In-Reply-To: <283964.patch.ce689654cf9b@nixpkgs.nixlore.dev>
References: <283964@nixpkgs.nixlore.dev> <283964.patch.ce689654cf9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283964#discussion_r1467684792
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlmi-auth/package.nix b/pkgs/by-name/tl/tlmi-auth/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    cmake
> +    openssl
> +  ];
> +
> +  meta = with lib; {

I'm not familiar with the tool but if it has a main executable then adding `mainProgram` would be nice, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
