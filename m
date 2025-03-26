From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warehouse: init at 2.0.2
Date: Wed, 26 Mar 2025 15:30:36 +0000
Message-ID: <393407.rc2014441772@nixpkgs.nixlore.dev>
In-Reply-To: <393407.patch.1d2cd5bfbbbf@nixpkgs.nixlore.dev>
References: <393407@nixpkgs.nixlore.dev> <393407.patch.1d2cd5bfbbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393407#discussion_r2014441772
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warehouse/package.nix b/pkgs/by-name/wa/warehouse/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH : "${flatpak-xdg-utils}/bin"
> +    )
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
