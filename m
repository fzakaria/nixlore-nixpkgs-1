From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Tue, 01 Apr 2025 13:35:43 +0000
Message-ID: <347605.rc2022873781@nixpkgs.nixlore.dev>
In-Reply-To: <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r2022873781
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.md b/nixos/modules/services/desktops/flatpak.md
> @@ -25,20 +25,74 @@ in other cases, you will need to add something like the following to your
>  }
>  ```
>  
> -Then, you will need to add a repository, for example,
> +## NixOS-integrated Flatpak Package Management {#nixos-integrated-flatpak-package-management}

NixOS manual [fails to build](https://github.com/NixOS/nixpkgs/actions/runs/14196885400/job/39774025885?pr=347605) due to keys not being present in `redirects.json`.

https://github.com/NixOS/nixpkgs/blob/ea9ac7437dd3d82fd16f2c0da4cb04a6bd8a25d3/nixos/doc/manual/redirects.json#L1199-L1210

We need to properly name the keys like `module-services-flatpak-declarative`, `module-services-flatpak-manual`
