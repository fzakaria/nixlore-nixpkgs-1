From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: init at 0.9.15
Date: Thu, 19 Dec 2024 23:38:34 +0000
Message-ID: <365059.rc1893264814@nixpkgs.nixlore.dev>
In-Reply-To: <365059.rc1887714573@nixpkgs.nixlore.dev>
References: <365059@nixpkgs.nixlore.dev> <365059.rc1887714573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365059#discussion_r1893264814
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    "--package"
> +    "lockbook-linux"
> +  ];
> +
> +  desktopItems = makeDesktopItem {
> +    desktopName = "Lockbook";
> +    name = "lockbook-desktop";
> +    comment = meta.description;

:heavy_check_mark:
