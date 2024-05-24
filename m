From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libnbd: init at 1.18.2
Date: Fri, 24 May 2024 13:17:11 +0000
Message-ID: <313358.rc1613471548@nixpkgs.nixlore.dev>
In-Reply-To: <313358.rc1613328423@nixpkgs.nixlore.dev>
References: <313358@nixpkgs.nixlore.dev> <313358.rc1613328423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313358#discussion_r1613471548
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnbd/default.nix b/pkgs/development/libraries/libnbd/default.nix
> @@ -32,8 +34,24 @@ stdenv.mkDerivation rec {
> [...]
> +      Version: ${version}
> +    EOT
> +  '';
> +
> +  outputs = [
> +    "out"
> +  ];
> +

Oops, that was from an earlier draft with multiple outputs ("out" and "python"). It can be safely removed.
