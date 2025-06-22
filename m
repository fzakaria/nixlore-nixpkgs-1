From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-emoji-selector: init at 0.1.5-unstable-2025-06-12
Date: Sun, 22 Jun 2025 08:47:11 +0000
Message-ID: <418854.rc2160267929@nixpkgs.nixlore.dev>
In-Reply-To: <418854.patch.312876f38c1c@nixpkgs.nixlore.dev>
References: <418854@nixpkgs.nixlore.dev> <418854.patch.312876f38c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418854#discussion_r2160267929
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applet-emoji-selector/package.nix b/pkgs/by-name/co/cosmic-ext-applet-emoji-selector/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    description = "Emoji selector applet for the COSMIC Desktop Environment";
> +    homepage = "https://github.com/leb-kuchen/cosmic-ext-applet-emoji-selector";
> +    license = with lib.licenses; [
> +      mit
> +      mpl20
> +    ];
> +    mainProgram = "cosmic-ext-applet-emoji-selector";
> +    maintainers = with lib.maintainers; [ HeitorAugustoLN ];

Do you want to add the cosmic team?
