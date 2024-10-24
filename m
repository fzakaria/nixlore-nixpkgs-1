From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfreeze: 0-unstable-2024-05-23 -> 0-unstable-2024-09-20
Date: Thu, 24 Oct 2024 12:14:04 +0000
Message-ID: <343515.rc1814858505@nixpkgs.nixlore.dev>
In-Reply-To: <343515.patch.71282d3d22ef@nixpkgs.nixlore.dev>
References: <343515@nixpkgs.nixlore.dev> <343515.patch.71282d3d22ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343515#discussion_r1814858505
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
> @@ -26,7 +29,10 @@ rustPlatform.buildRustPackage {
>      description = "Tool to freeze the screen of a Wayland compositor";
>      homepage = "https://github.com/Jappie3/wayfreeze";
>      license = licenses.agpl3Only;
> -    maintainers = with lib.maintainers; [ purrpurrn ];
> +    maintainers = with lib.maintainers; [
> +      purrpurrn
> +      jappie3 # lead dev of wayfreeze
> +    ];

This happens in https://github.com/NixOS/nixpkgs/pull/350921.

This PR will not work until that's merged anyways because they're not in the maintainers list.
