From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 09:59:05 +0000
Message-ID: <368404.rc1898408915@nixpkgs.nixlore.dev>
In-Reply-To: <368404.rc1898404608@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.rc1898404608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898408915
X-GitHub-Login: l0b0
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

> ~3 (maybe a few more fail) wip to fix upstream.

Would you be OK to link to the upstream work? Future devs will probably unironically love finding a "TODO: flip when [URL] is done" comment.
