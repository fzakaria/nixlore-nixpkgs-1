From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Thu, 08 May 2025 19:17:45 +0000
Message-ID: <396644.rc2080328299@nixpkgs.nixlore.dev>
In-Reply-To: <396644.rc2077141765@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.rc2077141765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2080328299
X-GitHub-Login: griffi-gh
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

it would prevent using relative paths in args so prob not worth it
