From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scc: 3.3.5 -> 3.4.0
Date: Wed, 30 Oct 2024 22:13:11 +0000
Message-ID: <350684.rc1823513533@nixpkgs.nixlore.dev>
In-Reply-To: <350684.patch.70e3fbac841d@nixpkgs.nixlore.dev>
References: <350684@nixpkgs.nixlore.dev> <350684.patch.70e3fbac841d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350684#discussion_r1823513533
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scc/package.nix b/pkgs/by-name/sc/scc/package.nix
> @@ -5,13 +5,13 @@
> [...]
>      owner = "boyter";
>      repo = "scc";
>      rev = "v${version}";
> -    hash = "sha256-7qenc/1FEwiyR7qz6u8L35Wb8zAUVQ5sG5bvYpZKdzs=";
> +    hash = "sha256-B6QYG4ZREZEaSfOLo5nwi6yFXkFBWvSsXwnZog1uBj8=";
>    };
>  
>    vendorHash = null;

Is it intentional that you build the `badges` binary? The readme only mentions their own hosted installation.
