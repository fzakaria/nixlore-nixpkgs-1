From: "Morxemplum" <Morxemplum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sat, 14 Dec 2024 20:44:23 +0000
Message-ID: <365142.rc1885383785@nixpkgs.nixlore.dev>
In-Reply-To: <365142.rc1885111135@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.rc1885111135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885383785
X-GitHub-Login: Morxemplum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix b/pkgs/by-name/mc/mcpelauncher-ui-qt/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    qt6.qtsvg
> +    qt6.qtwayland
> +    glfw
> +  ];
> +
> +  cmakeFlags = [
> +    "-Wno-dev"
> +    "-DCMAKE_BUILD_TYPE=Release"

My bad. I set this flag early on when I was basically trying to figure out why the project wasn't building and wanted to make sure that I was following the instructions to a T. I can remove this in some clean up.
