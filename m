From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweethome3d: add darwin support
Date: Tue, 04 Feb 2025 12:54:13 +0000
Message-ID: <375760.rc1941112131@nixpkgs.nixlore.dev>
In-Reply-To: <375760.patch.8cf2863ab8df@nixpkgs.nixlore.dev>
References: <375760@nixpkgs.nixlore.dev> <375760.patch.8cf2863ab8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375760#discussion_r1941112131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
> @@ -0,0 +1,132 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit pname version src;
> +
> +  sweethome3dItem = makeDesktopItem {
> +    desktopName = "Sweet Home 3D";
> +    name = finalAttrs.pname;
> +    icon = finalAttrs.pname;

```suggestion
    name = "sweethome3d";
    icon = "sweethome3d";
```
any change to this is wrong
