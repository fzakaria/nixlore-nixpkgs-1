From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw: 0.48.0 -> 0.49.0
Date: Sat, 05 Jul 2025 16:41:43 +0000
Message-ID: <422562.rc2187444412@nixpkgs.nixlore.dev>
In-Reply-To: <422562.patch.e30b6c889c04@nixpkgs.nixlore.dev>
References: <422562@nixpkgs.nixlore.dev> <422562.patch.e30b6c889c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422562#discussion_r2187444412
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mygui/package.nix b/pkgs/by-name/my/mygui/package.nix
> @@ -63,10 +68,12 @@ stdenv.mkDerivation rec {
>      "-DMYGUI_RENDERSYSTEM=${renderSystem}"

See:

- https://wiki.openmw.org/index.php?title=Development_Environment_Setup#MyGUI
- https://gitlab.com/OpenMW/openmw/-/issues/7717

```suggestion
    "-DMYGUI_RENDERSYSTEM=${renderSystem}"
    "-DMYGUI_DONT_USE_OBSOLETE=ON"
```
