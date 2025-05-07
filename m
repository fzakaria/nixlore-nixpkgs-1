From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Wed, 07 May 2025 08:49:09 +0000
Message-ID: <396644.rc2077141765@nixpkgs.nixlore.dev>
In-Reply-To: <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2077141765
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +            xorg.libXrandr
> +            openssl
> +            icu
> +          ]
> +        )
> +      }" \
> +      --set DOTNET_ROOT "$out/lib/pixieditor"
> +

https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2077125841

```suggestion
      --set DOTNET_ROOT "$out/lib/pixieditor" \
      --chdir "$out/lib/pixieditor"

```
