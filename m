From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ssh3: init at 0.1.7, nixos/ssh3: init
Date: Sat, 16 Dec 2023 20:34:18 +0000
Message-ID: <274704.rc1428908105@nixpkgs.nixlore.dev>
In-Reply-To: <274704.rc1428904802@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev> <274704.rc1428904802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704#discussion_r1428908105
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh3/package.nix b/pkgs/by-name/ss/ssh3/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  vendorHash = "sha256-ZtKxAKNyMnZ8v96GUUm4EukdIJD+ITDW9kHOez7nYmg=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "Revisit of the SSH protocol using QUIC + TLS 1.3 and HTTP authorization";

I don't recommend adopting upstream "faster and rich secure shell" representation. This is a preprint paper headline, not a faithful description of what it is right now.
