From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 09:56:26 +0000
Message-ID: <368404.rc1898407528@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898404608@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898404608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898407528
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    libXrandr
> +    oniguruma
> +    zlib
> +  ];
> +
> +  dontConfigure = true;
> +  # doCheck is set to false because unit tests currently fail inside the Nix sandbox.
> +  doCheck = false;

Zig doesn't really provide a way to exclude tests via the CLI, so we'd rather just fix them upstream at a later release
