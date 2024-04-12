From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Fri, 12 Apr 2024 19:37:15 +0000
Message-ID: <300917.rc1563095087@nixpkgs.nixlore.dev>
In-Reply-To: <300917.rc1552057800@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.rc1552057800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1563095087
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-frontend/package.nix b/pkgs/by-name/cr/crabfit-frontend/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  sourceRoot = "source/frontend";
> +
> +  patches = [
> +    ./01-localfont.patch
> +    ./02-standalone-app.patch
> +    ./03-frontend-url.patch
> +  ];

Can you use fetchpatch to get the patches from the pr instead of having them local. For more info please read https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches
