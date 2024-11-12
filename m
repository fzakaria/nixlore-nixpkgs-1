From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: 1.9.2 -> 2.0.1
Date: Tue, 12 Nov 2024 16:05:29 +0000
Message-ID: <352533.rc1838369398@nixpkgs.nixlore.dev>
In-Reply-To: <352533.patch.9f026257ddfd@nixpkgs.nixlore.dev>
References: <352533@nixpkgs.nixlore.dev> <352533.patch.9f026257ddfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352533#discussion_r1838369398
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -1,96 +1,89 @@
> [...]
>      owner = "Fallenbagel";
>      repo = "jellyseerr";
>      rev = "v${version}";
> -    hash = "sha256-TXe/k/pb7idu7G1wGu6TZksnoFQ5/PN0voVlve3k1UI=";
> +    hash = "sha256-ZqHm8GeougFGfOeHXit2+2dRMeQrGgt3kFlm7pUxWpg=";
>    };
>  
> -  packageJSON = ./package.json;

You can also delete `package.json` from nixpkgs.
