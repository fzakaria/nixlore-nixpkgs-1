From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackvoxel: init at 2.5
Date: Mon, 03 Mar 2025 15:26:43 +0000
Message-ID: <386453.rc1977717209@nixpkgs.nixlore.dev>
In-Reply-To: <386453.rc1977117253@nixpkgs.nixlore.dev>
References: <386453@nixpkgs.nixlore.dev> <386453.rc1977117253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386453#discussion_r1977717209
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  # data/gui/gametype_back.bmp isn't exactly the official icon but since
> +  # there is no official icon we use that one
> +  postInstall = ''
> +    convert gui/gametype_back.bmp blackvoxel.png
> +    install -Dm644 blackvoxel.png $out/share/icons/hicolor/1024x1024/apps/blackvoxel.png
> +  '';

Done
