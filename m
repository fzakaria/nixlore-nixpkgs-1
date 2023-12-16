From: "Lukas-Heiligenbrunner" <Lukas-Heiligenbrunner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gnome-,}resources: merge, fix up
Date: Sat, 16 Dec 2023 10:02:07 +0000
Message-ID: <273374.rc1428761604@nixpkgs.nixlore.dev>
In-Reply-To: <273374.rc1421800013@nixpkgs.nixlore.dev>
References: <273374@nixpkgs.nixlore.dev> <273374.rc1421800013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273374#discussion_r1428761604
X-GitHub-Login: Lukas-Heiligenbrunner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
> @@ -48,8 +50,19 @@ stdenv.mkDerivation (finalAttrs: {
>      glib
>      gtk4
>      libadwaita
> +    dmidecode
> +    util-linux
>    ];

@amaxine I guess you forgot about this one. Could you please remove the two lines and then I think this one can be merged. :)
