From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.7.5
Date: Wed, 17 Jul 2024 15:16:09 +0000
Message-ID: <324244.rc1681242179@nixpkgs.nixlore.dev>
In-Reply-To: <324244.rc1681179797@nixpkgs.nixlore.dev>
References: <324244@nixpkgs.nixlore.dev> <324244.rc1681179797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324244#discussion_r1681242179
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,19 +1,67 @@
> [...]
> +    wrapGAppsHook3
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    webkitgtk
> +    stdenv.cc.cc

I copied them from clash-verge. https://github.com/NixOS/nixpkgs/blob/aeda87464f545fbe4ebb26a79e547b097b04789a/pkgs/by-name/cl/clash-verge/package.nix#L33
