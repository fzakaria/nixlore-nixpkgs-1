From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/nh: allow flake uris to be set
Date: Sat, 23 Nov 2024 19:13:32 +0000
Message-ID: <358462.rc1855252414@nixpkgs.nixlore.dev>
In-Reply-To: <358462.rc1855243698@nixpkgs.nixlore.dev>
References: <358462@nixpkgs.nixlore.dev> <358462.rc1855243698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358462#discussion_r1855252414
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -15,10 +15,10 @@ in
> [...]
>  
>      flake = lib.mkOption {
> -      type = lib.types.nullOr lib.types.path;
> +      type = lib.types.nullOr lib.types.str;
>        default = null;
>        description = ''
> -        The path that will be used for the `FLAKE` environment variable.
> +        Any type of flake URI or a path that will be used for the `FLAKE` environment variable.

Whoms config should I add, or build up an crafted dummy? I was also thinking about that as the Auto-Upgrade provides one, but I didn't want to copy the example nor I wanted to artificially promote my own repos. I mean if all a fine with that, I can do so.

Or do we have any other reasonable?
