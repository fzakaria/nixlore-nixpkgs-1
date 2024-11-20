From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.merkuro: add missing dependency on qtlocation
Date: Wed, 20 Nov 2024 17:40:11 +0000
Message-ID: <357610.rc1850740078@nixpkgs.nixlore.dev>
In-Reply-To: <357610.patch.62ccec5d8a55@nixpkgs.nixlore.dev>
References: <357610@nixpkgs.nixlore.dev> <357610.patch.62ccec5d8a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357610#discussion_r1850740078
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/merkuro/default.nix b/pkgs/kde/gear/merkuro/default.nix
> @@ -2,12 +2,14 @@
>    mkKdeDerivation,
>    qtsvg,
>    libplasma,
> +  qtlocation,

nit: can you order it so Qt bits go first, and then the other stuff?
