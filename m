From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] andromeda-gtk-theme: init at version 0-unstable-2024-03-04
Date: Sat, 09 Mar 2024 07:25:47 +0000
Message-ID: <294436.rc1518508605@nixpkgs.nixlore.dev>
In-Reply-To: <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
References: <294436@nixpkgs.nixlore.dev> <294436.patch.30baa5a96a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294436#discussion_r1518508605
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/andromeda-gtk-theme/default.nix b/pkgs/data/themes/andromeda-gtk-theme/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/themes/Andromeda-gtk
> +    cp -r $src/* $out/share/themes/Andromeda-gtk
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    description = "An elegant dark theme for gnome, mate, budgie, cinnamon, xfce";
```
See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
