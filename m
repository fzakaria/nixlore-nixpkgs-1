From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jnv: init at 0.1.2
Date: Wed, 20 Mar 2024 15:35:58 +0000
Message-ID: <297476.rc1532316722@nixpkgs.nixlore.dev>
In-Reply-To: <297476.patch.623abc9470a2@nixpkgs.nixlore.dev>
References: <297476@nixpkgs.nixlore.dev> <297476.patch.623abc9470a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297476#discussion_r1532316722
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jn/jnv/package.nix b/pkgs/by-name/jn/jnv/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    automake
> +    clang
> +    libclang
> +    libtool
> +  ];
> +
> +  cargoPatches = [
> +    ./cargo-lock.patch

And don't forget about the cargoLock.lockFile attribute!

https://github.com/NixOS/nixpkgs/blob/e671d3bbbda9b2bec8fa119aa1ff46499118ef17/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file
