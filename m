From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.lunar-calendar: fix usability
Date: Fri, 07 Feb 2025 09:32:22 +0000
Message-ID: <352896.rc1946235776@nixpkgs.nixlore.dev>
In-Reply-To: <352896.patch.f27475e3ed16@nixpkgs.nixlore.dev>
References: <352896@nixpkgs.nixlore.dev> <352896.patch.f27475e3ed16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352896#discussion_r1946235776
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -110,6 +114,35 @@ super: lib.trivial.pipe super [
>      ];
>    }))
>  
> +  (patchExtension "lunarcal@ailin.nemui" (old: let
> +    chinese-calendar = stdenvNoCC.mkDerivation (finalAttrs: {
> +      pname = "chinese-calendar";
> +      version = "20240107";

It is unclear what version corresponds to which extension version and how this would get updated.
