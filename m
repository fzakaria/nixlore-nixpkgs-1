From: "RGBCube" <RGBCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-cursors: init at unstable-2023-11-30
Date: Fri, 01 Dec 2023 15:35:01 +0000
Message-ID: <271281.rc1412256125@nixpkgs.nixlore.dev>
In-Reply-To: <271281.rc1412230016@nixpkgs.nixlore.dev>
References: <271281@nixpkgs.nixlore.dev> <271281.rc1412230016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271281#discussion_r1412256125
X-GitHub-Login: RGBCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-cursors/package.nix b/pkgs/by-name/ma/material-cursors/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/icons
> +    cp -r dist/* $out/share/icons/
> +
> +    runHook postInstall
> +  '';

wouldn't this error since the script uses bash?
