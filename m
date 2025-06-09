From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psfeditor: init at 0-unstable-2025-04-07
Date: Mon, 09 Jun 2025 15:33:04 +0000
Message-ID: <396886.rc2135951522@nixpkgs.nixlore.dev>
In-Reply-To: <396886.rc2135904484@nixpkgs.nixlore.dev>
References: <396886@nixpkgs.nixlore.dev> <396886.rc2135904484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396886#discussion_r2135951522
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psfeditor/package.nix b/pkgs/by-name/ps/psfeditor/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $out/bin
> +    install ./PSFEditor $out/bin/

Thanks for the feedback. Your decision is reasonable. The images directory also doesn't contain an image suitable for an icon. https://github.com/ideras/PSFEditor/tree/1942494a110b100e7609c10e0e3c2a7258cd20d4/rc/images
