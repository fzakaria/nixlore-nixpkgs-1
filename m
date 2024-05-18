From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collision: fix build, update
Date: Sat, 18 May 2024 13:33:34 +0000
Message-ID: <312290.rc1605791016@nixpkgs.nixlore.dev>
In-Reply-To: <312290.rc1604444224@nixpkgs.nixlore.dev>
References: <312290@nixpkgs.nixlore.dev> <312290.rc1604444224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312290#discussion_r1605791016
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -10,18 +10,39 @@
> [...]
> +    rm lib/gi-crystal
> +    cp -rL lib lib-mut
> +    chmod -R +w lib-mut
> +    rm -rf lib
> +    mv lib-mut lib
> +  '';
> +
>    shardsFile = ./shards.nix;

Done
