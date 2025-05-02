From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pencil2d: init at 0.7.0
Date: Fri, 02 May 2025 07:17:38 +0000
Message-ID: <402895.rc2071203174@nixpkgs.nixlore.dev>
In-Reply-To: <402895.rc2070511934@nixpkgs.nixlore.dev>
References: <402895@nixpkgs.nixlore.dev> <402895.rc2070511934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402895#discussion_r2071203174
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pencil2d/package.nix b/pkgs/by-name/pe/pencil2d/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    qtmultimedia
> +    qtsvg
> +    qtwayland
> +  ];
> +
> +  meta = {
> +    description = "An easy, intuitive tool to make 2D hand-drawn animations";
> +    homepage = "https://www.pencil2d.org/";

There _is_ an option to download from pencil2d, so I think that should be https://www.pencil2d.org/download/?
