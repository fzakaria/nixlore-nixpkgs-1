From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: init at 3.1.0
Date: Mon, 08 Jul 2024 15:10:45 +0000
Message-ID: <325046.rc1668825330@nixpkgs.nixlore.dev>
In-Reply-To: <325046.rc1667745330@nixpkgs.nixlore.dev>
References: <325046@nixpkgs.nixlore.dev> <325046.rc1667745330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325046#discussion_r1668825330
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-j0Z9OEwQx3RB2cni9eK3gYfwkhOc2ST213b6VseaVzg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  strictdDeps = true;

Oops, fixed.
