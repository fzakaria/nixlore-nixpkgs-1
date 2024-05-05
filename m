From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gate: init at 0.36.7
Date: Sun, 05 May 2024 13:45:04 +0000
Message-ID: <309073.rc1590317792@nixpkgs.nixlore.dev>
In-Reply-To: <309073.patch.615655491933@nixpkgs.nixlore.dev>
References: <309073@nixpkgs.nixlore.dev> <309073.patch.615655491933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309073#discussion_r1590317792
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-dswNJQWqN+u/mnpbj9se2j9uEi0ewNTXVlN3WnNbcyg=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = {
> +    description = "High-Performance, Low-Memory, Lightweight, Extensible Minecraft Reverse Proxy with Excellent Multi-Protocol Version Support - Velocity/Bungee Replacement - Ready for dev and large deploy";

Minor-ish nit that slipped my mind, but I believe there is an implicit character limit for description. Try to restrict `description` to 80 characters, and add a longer description in `longDescription` instead
