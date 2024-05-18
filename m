From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccinifier-gui: init at 8.0.0
Date: Sat, 18 May 2024 14:11:46 +0000
Message-ID: <312665.rc1605796125@nixpkgs.nixlore.dev>
In-Reply-To: <312665@nixpkgs.nixlore.dev>
References: <312665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312665#discussion_r1605796125
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccinifier/package.nix b/pkgs/by-name/ca/catppuccinifier/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      openssl_3
> +      librsvg
> +    ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      install -Dm555 installation-files/catppuccinifier-gui "$out/bin/catppuccinifier"

The executable can also remain it's original name.
