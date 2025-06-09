From: "tuxy" <tuxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Mon, 09 Jun 2025 11:34:07 +0000
Message-ID: <415209.rc2135559501@nixpkgs.nixlore.dev>
In-Reply-To: <415209.rc2135185092@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.rc2135185092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2135559501
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    SDL2
> +    vulkan-headers
> +    vulkan-loader
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    clang --version

Yep I got it. Accidentally left it behind when testing :)
