From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] landrop: init at 0.4.0
Date: Sat, 10 Aug 2024 16:04:52 +0000
Message-ID: <288578.rc1712667850@nixpkgs.nixlore.dev>
In-Reply-To: <288578.patch.0d90f70d3b53@nixpkgs.nixlore.dev>
References: <288578@nixpkgs.nixlore.dev> <288578.patch.0d90f70d3b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288578#discussion_r1712667850
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/landrop/package.nix b/pkgs/by-name/la/landrop/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    qt6.qmake
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [ libsodium ];

```suggestion
  buildInputs = [ 
    libsodium
    qt6.qtwayland
  ];
```
