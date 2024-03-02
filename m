From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep: replace custom builder with hooks
Date: Sat, 02 Mar 2024 20:01:27 +0000
Message-ID: <275111.rc1510029595@nixpkgs.nixlore.dev>
In-Reply-To: <275111.patch.4d3910b48038@nixpkgs.nixlore.dev>
References: <275111@nixpkgs.nixlore.dev> <275111.patch.4d3910b48038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275111#discussion_r1510029595
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnustep/back/default.nix b/pkgs/desktops/gnustep/back/default.nix
> @@ -1,26 +1,35 @@
> [...]
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ make pkg-config wrapGNUstepAppsHook ];
>    buildInputs = [ cairo base gui fontconfig freetype libXft libXmu ];
> +
>    meta = {
>      description = "A generic backend for GNUstep";
> +    homepage = "https://gnustep.github.org/";

```suggestion
    homepage = "https://gnustep.github.io/";
```

Same for the others.
