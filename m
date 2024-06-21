From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flatpak: adopt; modernize
Date: Fri, 21 Jun 2024 14:44:29 +0000
Message-ID: <319161.rc1649064167@nixpkgs.nixlore.dev>
In-Reply-To: <319161.patch.0949980cd29f@nixpkgs.nixlore.dev>
References: <319161@nixpkgs.nixlore.dev> <319161.patch.0949980cd29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319161#discussion_r1649064167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -1,75 +1,90 @@
> [...]
> +    "devdoc"
> +    "installedTests"
> +  ];
>  
>    src = fetchurl {
>      url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
> -    sha256 = "sha256-U482ssb4xw7v0S0TrVsa2DCCAQaovTqfa45NnegeSUY="; # Taken from https://github.com/flatpak/flatpak/releases/
> +    hash = "sha256-U482ssb4xw7v0S0TrVsa2DCCAQaovTqfa45NnegeSUY="; # Taken from https://github.com/flatpak/flatpak/releases/

This comment no longer applies.
