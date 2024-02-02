From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste64: add package
Date: Fri, 02 Feb 2024 06:20:02 +0000
Message-ID: <285232.rc1475589736@nixpkgs.nixlore.dev>
In-Reply-To: <285232.rc1475586918@nixpkgs.nixlore.dev>
References: <285232@nixpkgs.nixlore.dev> <285232.rc1475586918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285232#discussion_r1475589736
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      libXext
> +      libXcursor
> +      libXi
> +      libXrandr
> +    ]
> +    ++ lib.optionals withSELinux [ libselinux ];
> +
> +  postFixup = ''

No reason! just didn't think to use it!
