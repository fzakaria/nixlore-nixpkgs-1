From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] jellyseerr: 1.9.2 -> 2.0.1
Date: Wed, 30 Oct 2024 18:32:09 +0000
Message-ID: <350376.rc1823189244@nixpkgs.nixlore.dev>
In-Reply-To: <350376.r2405928953@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev> <350376.r2405928953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376#discussion_r1823189244
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
> @@ -1,78 +1,71 @@
> [...]
>      owner = "Fallenbagel";
>      repo = "jellyseerr";
>      rev = "v${version}";
> -    hash = "sha256-TXe/k/pb7idu7G1wGu6TZksnoFQ5/PN0voVlve3k1UI=";
> +    hash = "sha256-ZqHm8GeougFGfOeHXit2+2dRMeQrGgt3kFlm7pUxWpg=";
>    };
>  
> -  packageJSON = ./package.json;

Please also delete `package.json`.
