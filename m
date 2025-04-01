From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Tue, 01 Apr 2025 20:23:53 +0000
Message-ID: <347605.rc2023626992@nixpkgs.nixlore.dev>
In-Reply-To: <347605.rc2022895885@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.rc2022895885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r2023626992
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -22,12 +62,73 @@ in
> [...]
> +        );
> +        default = null;
> +        example = {
> +          name = "flathub";
> +          url = "https://flathub.org/repo/flathub.flatpakrepo";
> +        };
> +        description = "Flatpak remote to add. If null, no remote will be added automatically.";
> +      };

I just made Flathub the default remote. And @JohnRTitor btw I just created the `remotes` list option
