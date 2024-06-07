From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 16:32:17 +0000
Message-ID: <317959.rc1631451502@nixpkgs.nixlore.dev>
In-Reply-To: <317959.patch.fd6ca8d0f59a@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.patch.fd6ca8d0f59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1631451502
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/moc/default.nix b/pkgs/applications/audio/moc/default.nix
> @@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    meta = with lib; {
> -    description = "An ncurses console audio player designed to be powerful and easy to use";
> +    description = "Ncurses console audio player designed to be powerful and easy to use";

ncurses does some effort to have its name written in the same capitalization here: https://invisible-island.net/ncurses/announce.html

Since this is not an option how it's done there, maybe better to leave it lower case:

```suggestion
    description = "ncurses console audio player designed to be powerful and easy to use";
```
