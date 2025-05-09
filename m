From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.17.1 -> 1.18.0
Date: Fri, 09 May 2025 23:30:55 +0000
Message-ID: <405666.rc2082629827@nixpkgs.nixlore.dev>
In-Reply-To: <405666.patch.9f4d5af6082f@nixpkgs.nixlore.dev>
References: <405666@nixpkgs.nixlore.dev> <405666.patch.9f4d5af6082f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405666#discussion_r2082629827
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
> @@ -12,13 +12,13 @@
> [...]
>      owner = "TecharoHQ";
>      repo = "anubis";
>      tag = "v${version}";
> -    hash = "sha256-8b2rVVuxhsY0+5IZvzMm7ki3HGbJAnUUoAqpD1PuqZ4=";
> +    hash = "sha256-grtzkNxgShbldjm+lnANbKVhkUrbwseAT1NaBL85mHg=";
>    };
>  
>    anubisXess = buildNpmPackage {

npmDepsHash here should be ``sha256-hTKTTBmfMGv6I+4YbWrOt6F+qD6ysVYi+DEC1konBFk=``
