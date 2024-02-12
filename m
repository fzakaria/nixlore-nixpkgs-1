From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep: replace custom builder with hooks
Date: Mon, 12 Feb 2024 20:51:50 +0000
Message-ID: <275111.rc1486757911@nixpkgs.nixlore.dev>
In-Reply-To: <275111.patch.4d3910b48038@nixpkgs.nixlore.dev>
References: <275111@nixpkgs.nixlore.dev> <275111.patch.4d3910b48038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275111#discussion_r1486757911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnustep/gui/default.nix b/pkgs/desktops/gnustep/gui/default.nix
> @@ -1,19 +1,32 @@
> [...]
>    patches = [
>      ./fixup-all.patch
>    ];
>    meta = {
> +    changelog = "https://github.com/gnustep/libs-gui/releases/tag/gui-${builtins.replaceStrings [ "." ] [ "_" ] self.version}";
>      description = "A GUI class library of GNUstep";
> -    changelog = "https://github.com/gnustep/libs-gui/releases/tag/gui-${builtins.replaceStrings [ "." ] [ "_" ] version}";
> +    homepage = "http://gnustep.org/";

```suggestion
    homepage = "https://gnustep.github.io/";
```
this is just a redirect to a site which supports https :)
