From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coyim: migrate to buildGoModule
Date: Tue, 11 Jun 2024 07:33:21 +0000
Message-ID: <318581.rc1634347967@nixpkgs.nixlore.dev>
In-Reply-To: <318581.patch.47b635023459@nixpkgs.nixlore.dev>
References: <318581@nixpkgs.nixlore.dev> <318581.patch.47b635023459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318581#discussion_r1634347967
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coyim/package.nix b/pkgs/by-name/co/coyim/package.nix
> @@ -11,28 +11,28 @@
> [...]
>    nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
>  
>    buildInputs = [ glib cairo gdk-pixbuf gtk3 gnome.adwaita-icon-theme ];
>  
> -  meta = with lib; {
> -    description = "Safe and secure chat client";
> +  meta = {
> +    description = "a safe and secure chat client";

```suggestion
    description = "Safe and secure chat client";
```
