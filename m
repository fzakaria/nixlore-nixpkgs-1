From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 17:01:22 +0000
Message-ID: <317959.rc1631479104@nixpkgs.nixlore.dev>
In-Reply-To: <317959.rc1631451502@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.rc1631451502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1631479104
X-GitHub-Login: afh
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

What are your thoughts on this:
```suggestion
    description = "Console audio player designed to be powerful and easy to use";
```
