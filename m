From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deej: init at 0.9.10
Date: Sat, 04 Jan 2025 16:53:52 +0000
Message-ID: <298188.rc1903125271@nixpkgs.nixlore.dev>
In-Reply-To: <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
References: <298188@nixpkgs.nixlore.dev> <298188.patch.eabf4dfe2d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298188#discussion_r1903125271
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deej/package.nix b/pkgs/by-name/de/deej/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libappindicator-gtk3 webkitgtk ];
> +  postInstall = "mv $out/bin/cmd $out/bin/deej";
> +
> +  meta = with lib; {
> +    description = "An open-source hardware volume mixer";

```suggestion
    description = "Open-source hardware volume mixer";
```
