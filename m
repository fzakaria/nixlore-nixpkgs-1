From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: 4.1.0 -> 5.0.0
Date: Wed, 27 Nov 2024 10:45:09 +0000
Message-ID: <359479.rc1860433675@nixpkgs.nixlore.dev>
In-Reply-To: <359479.patch.7c9fe1b04cd7@nixpkgs.nixlore.dev>
References: <359479@nixpkgs.nixlore.dev> <359479.patch.7c9fe1b04cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359479#discussion_r1860433675
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -118,7 +90,11 @@ python3.pkgs.buildPythonApplication rec {
>      '';
>      license = licenses.gpl2;
>      platforms = platforms.unix;
> +    badPlatforms = platforms.darwin;

This compiles and runs just fine on Darwin.
