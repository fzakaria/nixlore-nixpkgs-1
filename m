From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: init at 3.1.0
Date: Sat, 06 Jul 2024 15:20:12 +0000
Message-ID: <325046.rc1667381598@nixpkgs.nixlore.dev>
In-Reply-To: <325046.rc1667376960@nixpkgs.nixlore.dev>
References: <325046@nixpkgs.nixlore.dev> <325046.rc1667376960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325046#discussion_r1667381598
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-j0Z9OEwQx3RB2cni9eK3gYfwkhOc2ST213b6VseaVzg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +

Since strictDeps turns on extra checks, I prefer to enable it.

In case of not working, I set it explicitly as `false`, plus a comment summarizing the error.
