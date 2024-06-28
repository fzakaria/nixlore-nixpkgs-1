From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picocrypt: init at 1.34
Date: Fri, 28 Jun 2024 11:20:57 +0000
Message-ID: <322846.rc1658539818@nixpkgs.nixlore.dev>
In-Reply-To: <322846.patch.ead4ee2f6f61@nixpkgs.nixlore.dev>
References: <322846@nixpkgs.nixlore.dev> <322846.patch.ead4ee2f6f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322846#discussion_r1658539818
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt/package.nix b/pkgs/by-name/pi/picocrypt/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    xorg.libXxf86vm
> +    libGL.dev
> +    gtk3
> +  ];
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    pkg-config

```suggestion
    pkg-config
    wrapGAppsHook3
```

You never know when will others request you to add it. Just add it in case of gtk3/4.
