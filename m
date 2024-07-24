From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] previewqt: init at 3.0
Date: Wed, 24 Jul 2024 05:02:13 +0000
Message-ID: <329066.rc1689130172@nixpkgs.nixlore.dev>
In-Reply-To: <329066.patch.d1877bdca487@nixpkgs.nixlore.dev>
References: <329066@nixpkgs.nixlore.dev> <329066.patch.d1877bdca487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329066#discussion_r1689130172
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/previewqt/package.nix b/pkgs/by-name/pr/previewqt/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    kdePackages.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    exiv2
> +    imagemagick
> +    kdePackages.poppler
> +    kdePackages.qmake

This project uses cmake to build, does it still need qmake?
