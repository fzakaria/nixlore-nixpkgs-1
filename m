From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] sddm.theme => sddm.themePackage
Date: Thu, 19 Nov 2026 15:56:43 +0000
Message-ID: <412905.rc4631322898@nixpkgs.nixlore.dev>
In-Reply-To: <412905.rc4631212526@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev> <412905.rc4631212526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905#discussion_r4631322898
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
> @@ -1,20 +1,16 @@
> [...]
> +  buildSddmThemePackage,
>    fetchFromGitHub,
>    installFonts,
>    kdePackages,
> -  formats,
>    nix-update-script,
> -  themeConfig ? null,
>    embeddedTheme ? "astronaut",

Not a fan of this, honestly. Do we really need to rebuild every theme package to choose the default theme? Why not just have an option for it instead?
