From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pkgs/applications: Fix some unstableGitUpdater users
Date: Mon, 29 Apr 2024 23:23:00 +0000
Message-ID: <307745.rc1583893988@nixpkgs.nixlore.dev>
In-Reply-To: <307745.patch.9da8c931d7a7@nixpkgs.nixlore.dev>
References: <307745@nixpkgs.nixlore.dev> <307745.patch.9da8c931d7a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307745#discussion_r1583893988
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/retroarch-assets.nix b/pkgs/applications/emulators/retroarch/retroarch-assets.nix
> @@ -6,7 +6,7 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "retroarch-assets";
> -  version = "unstable-2024-04-24";
> +  version = "0-unstable-2024-04-24";

```suggestion
  version = "1.17.0-unstable-2024-04-24";
```

seems like this has a proper tag?
https://github.com/libretro/retroarch-assets/releases/tag/v1.17.0
