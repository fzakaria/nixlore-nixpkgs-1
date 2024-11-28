From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicadAddons.kikit, kicadAddons.kikit-library: add pname
Date: Thu, 28 Nov 2024 09:12:23 +0000
Message-ID: <359681.rc1861788339@nixpkgs.nixlore.dev>
In-Reply-To: <359681.patch.943a522712ca@nixpkgs.nixlore.dev>
References: <359681@nixpkgs.nixlore.dev> <359681.patch.943a522712ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359681#discussion_r1861788339
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/addons/kikit.nix b/pkgs/applications/science/electronics/kicad/addons/kikit.nix
> @@ -30,10 +31,15 @@ let
>    targetSpec = targetSpecs.${addonName};
>  in
>  stdenv.mkDerivation {
> +  pname = addonName;
>    name = "kicadaddon-${addonName}";

name get created automaticly later
```suggestion
  pname = "kicadaddon-${addonName}";
```
