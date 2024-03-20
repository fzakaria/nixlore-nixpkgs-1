From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.jellycon: init at 0.8.0
Date: Wed, 20 Mar 2024 01:33:43 +0000
Message-ID: <297181.rc1531428848@nixpkgs.nixlore.dev>
In-Reply-To: <297181.patch.fbc71541101a@nixpkgs.nixlore.dev>
References: <297181@nixpkgs.nixlore.dev> <297181.patch.fbc71541101a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297181#discussion_r1531428848
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/jellycon/default.nix b/pkgs/applications/video/kodi/addons/jellycon/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    signals
> +    websocket
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jellyfin/jellycon";
> +    description = "A lightweight Kodi add-on for Jellyfin";
> +    longDdescription = ''

```suggestion
    longDescription = ''
```
