From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Sat, 14 Jun 2025 23:04:56 +0000
Message-ID: <414318.rc2147371837@nixpkgs.nixlore.dev>
In-Reply-To: <414318.patch.b116a64056a1@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev> <414318.patch.b116a64056a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#discussion_r2147371837
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    copyDesktopItems
> +    autoPatchelfHook
> +    flatpak
> +    ostree
> +    patchelf
> +    qt5.wrapQtAppsHook
> +    makeWrapper
> +  ];

I'd sort these for readability
