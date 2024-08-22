From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kazv: init at 0.5.0
Date: Thu, 22 Aug 2024 08:53:45 +0000
Message-ID: <334844.rc1726639237@nixpkgs.nixlore.dev>
In-Reply-To: <334844.rc1726617058@nixpkgs.nixlore.dev>
References: <334844@nixpkgs.nixlore.dev> <334844.rc1726617058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334844#discussion_r1726639237
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazv/package.nix b/pkgs/by-name/ka/kazv/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  cryptopp,
> +  extra-cmake-modules,
> +  immer,
> +  kdePackages,
> +  lager,
> +  libkazv,
> +  nlohmann_json,
> +  olm,

I know, and that's fine by me. By the way, @tusooa (kazv dev) is spearheading the ecosystem-wide migration of c++ clients to vodozemac-bindings https://iron.lily-is.land/project/view/10/ :)
