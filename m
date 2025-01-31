From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Fri, 31 Jan 2025 09:42:30 +0000
Message-ID: <366007.rc1936953725@nixpkgs.nixlore.dev>
In-Reply-To: <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.patch.1b9ee04dbaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1936953725
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    xorg.libXext
> +    xorg.libXfixes
> +    xorg.libXrandr
> +    xorg.libxcb
> +  ];
> +
> +  preFixup = ''
> +    addAutoPatchelfSearchPath $out/opt/Foxglove Studio/

```suggestion
    addAutoPatchelfSearchPath "$out/opt/Foxglove Studio/"
```
