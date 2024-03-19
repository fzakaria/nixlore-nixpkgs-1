From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Tue, 19 Mar 2024 13:04:31 +0000
Message-ID: <295600.rc1530327553@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1527201502@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1527201502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1530327553
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "protonmail-bridge-gui";
> +
> +  inherit (protonmail-bridge) version src;
> +
> +  patches = [
> +    ./use-nix-googletest.patch
> +    ./designator-order-fix.patch
> +  ];

No, I don't use it, just using the helpful review messages. Maybe you can ask @jtojnar if you need help with it.
