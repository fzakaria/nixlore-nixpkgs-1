From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-allusive: 0.3.2 -> 1.2.3
Date: Tue, 31 Oct 2023 17:46:18 +0000
Message-ID: <264565.rc1377967137@nixpkgs.nixlore.dev>
In-Reply-To: <264565.patch.4bc3f5bb12eb@nixpkgs.nixlore.dev>
References: <264565@nixpkgs.nixlore.dev> <264565.patch.4bc3f5bb12eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264565#discussion_r1377967137
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-allusive.nix b/pkgs/applications/window-managers/picom/picom-allusive.nix
> @@ -19,7 +19,7 @@ picom.overrideAttrs (oldAttrs: rec {
>    '' + (lib.optionalString (oldAttrs ? postInstall) oldAttrs.postInstall);
>  
>    meta = (builtins.removeAttrs oldAttrs.meta [ "longDescription" ]) // {
> -    description = "A fork of picom featuring improved animations and other features";
> +    description = "The only Picom fork you will ever need. With Animations and More.";

desc shouldn't end in a period
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
