From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Wed, 20 Mar 2024 15:16:05 +0000
Message-ID: <297476.rc1532275678@nixpkgs.nixlore.dev>
In-Reply-To: <297476.r1949206116@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.r1949206116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1532275678
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jnv/default.nix b/pkgs/development/tools/jnv/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    autoconf
> +    automake
> +    clang
> +    libclang
> +    libtool
> +  ];
> +
> +  cargoPatches = [

Maybe it's better to wait for https://github.com/ynqa/jnv/commit/57a8e9d01d3019aeb5b86fe761f6e7014939667a#r140025348?
